From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/testing: Encode videos by default
Date: Mon, 28 May 2018 07:07:39 +0000
Message-ID: <41165.patch.950ec555aebf@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/950ec555aebf25f12c0008ea353a9541ec0bd092
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now encodes the raw video frames for every single VM test in our
internal format. Due to compression the average video file size is about
~3M so I think it's a good idea to enable it by default so we can see
post-mortem what went wrong.

Instead of killing the machines with the SIGKILL signal during cleanup,
we now kill it with SIGTERM because otherwise the atexit() handler
doesn't run and we get a video file without the gzip buffer flushed.

I'm also adding a helper attribute called 'videos' to every test, so
that all these videos can be encoded on Hydra. The derivation propagates
the build products from the actual test runner and also adds videos to
the Hydra build products.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/lib/test-driver/test_driver/machine.py | 18 ++++++++++++++--
 nixos/lib/testing/default.nix                |  1 +
 nixos/lib/testing/video.nix                  | 22 ++++++++++++++++++++
 3 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 nixos/lib/testing/video.nix

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 809fd690d717..567a105f5b65 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -1,3 +1,4 @@
+from abc import ABCMeta, abstractmethod
 from contextlib import _GeneratorContextManager, nullcontext
 from pathlib import Path
 from queue import Queue
@@ -132,7 +133,7 @@ def retry(fn: Callable, timeout: int = 900) -> None:
         raise Exception(f"action timed out after {timeout} seconds")
 
 
-class StartCommand:
+class StartCommand(metaclass=ABCMeta):
     """The Base Start Command knows how to append the necessary
     runtime qemu options as determined by a particular test driver
     run. Any such start command is expected to happily receive and
@@ -141,6 +142,11 @@ class StartCommand:
 
     _cmd: str
 
+    @property
+    @abstractmethod
+    def machine_name(self) -> str:
+        raise NotImplementedError("No machine_name property defined")
+
     def cmd(
         self,
         monitor_socket_path: Path,
@@ -150,7 +156,9 @@ class StartCommand:
         display_opts = ""
         display_available = any(x in os.environ for x in ["DISPLAY", "WAYLAND_DISPLAY"])
         if not display_available:
-            display_opts += " -nographic"
+            capture_file = Path(os.environ.get("out", Path.cwd()))
+            capture_file /= f"{self.machine_name}.video"
+            display_opts += f" -nixos-test {shlex.quote(str(capture_file))}"
 
         # qemu options
         qemu_opts = (
@@ -234,8 +242,11 @@ class LegacyStartCommand(StartCommand):
     Legacy.
     """
 
+    machine_name: str
+
     def __init__(
         self,
+        machine_name: str,
         netBackendArgs: Optional[str] = None,
         netFrontendArgs: Optional[str] = None,
         hda: Optional[Tuple[Path, str]] = None,
@@ -245,6 +256,8 @@ class LegacyStartCommand(StartCommand):
         qemuBinary: Optional[str] = None,
         qemuFlags: Optional[str] = None,
     ):
+        self.machine_name = machine_name
+
         if qemuBinary is not None:
             self._cmd = qemuBinary
         else:
@@ -379,6 +392,7 @@ class Machine:
             hda_arg_path: Path = Path(hda_arg)
             hda = (hda_arg_path, args.get("hdaInterface", ""))
         return LegacyStartCommand(
+            machine_name=args.get("name", "machine"),
             netBackendArgs=args.get("netBackendArgs"),
             netFrontendArgs=args.get("netFrontendArgs"),
             hda=hda,
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index a89f734b1e64..0382640e08bf 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -19,6 +19,7 @@ let
     ./pkgs.nix
     ./run.nix
     ./testScript.nix
+    ./video.nix
   ];
 
 in
diff --git a/nixos/lib/testing/video.nix b/nixos/lib/testing/video.nix
new file mode 100644
index 000000000000..09caae3f89cc
--- /dev/null
+++ b/nixos/lib/testing/video.nix
@@ -0,0 +1,22 @@
+{ config, pkgs, ... }:
+
+{
+  passthru.videos = pkgs.runCommand "vm-test-run-${config.name}-videos" {
+    src = config.test;
+    nativeBuildInputs = [ pkgs.qemu_test ];
+  } ''
+    mkdir -p "$out/nix-support"
+    if [ -e "$src/nix-support/hydra-build-products" ]; then
+      cp "$src/nix-support/hydra-build-products" \
+        > "$out/nix-support/hydra-build-products"
+    fi
+
+    for video in "$src/"*.video; do
+      vidbase="$(basename "$video")"
+      destfile="''${vidbase%.*}.webm"
+      nixos-test-encode-video "$video" "$out/$destfile"
+      echo "report video $out $destfile" \
+        >> "$out/nix-support/hydra-build-products"
+    done
+  '';
+}
