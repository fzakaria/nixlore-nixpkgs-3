From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nixosTests.keymap: wait for terminal focus before typing
Date: Sat, 26 Dec 2026 20:31:48 +0000
Message-ID: <607759.patch.2a0babf4e679@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/2a0babf4e6791a0352dd226df418ac86f18e8894
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/keymap.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index 3592ebadad0a..5a467548d3d4 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -47,7 +47,7 @@ let
         import shlex
 
 
-        def run_test_case(cmd, inputs, expected):
+        def run_test_case(cmd, inputs, expected, focus_window=None):
             assert len(inputs) == len(expected)
             machine.execute("rm -f ${readyFile} ${resultFile}")
 
@@ -63,6 +63,16 @@ let
             # wait for reader to be ready
             machine.wait_for_file("${readyFile}")
 
+            # Keys go to the window that has the input focus. On a loaded
+            # machine the window manager can focus the terminal only after the
+            # reader is already waiting, and keys sent before that are lost,
+            # causing the test to be flaky under heavy load.
+            if focus_window is not None:
+                machine.wait_until_succeeds(
+                    "DISPLAY=:0 ${pkgs.xdotool}/bin/xdotool getwindowfocus getwindowname"
+                    f" | grep -qx {focus_window}"
+                )
+
             # send all keys
             for key in inputs:
                 machine.send_key(key)
@@ -98,6 +108,7 @@ let
                         command,
                         test_data["qwerty"],
                         test_data["expect"],
+                        focus_window=("testterm" if keymap_env_name == "Xorg Keymap" else None),
                     )
       '';
     };
