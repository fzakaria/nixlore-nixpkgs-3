From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-container: 1.0.1 -> 1.1.0
Date: Tue, 15 Dec 2026 03:23:09 +0000
Message-ID: <602624.patch.b99f7f3232d7@nixpkgs.nixlore.dev>
In-Reply-To: <602624@nixpkgs.nixlore.dev>
References: <602624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602624/commits/b99f7f3232d74322be607d6115d96677d0b3a897
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md |  7 +++++++
 pkgs/by-name/ex/extra-container/package.nix       | 15 +++++++++++----
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 007b6522bfe4..1a5f5c8a03be 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -27,6 +27,13 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- `extra-container` has been updated to 1.1.0, which changes how containers with `extra.enableSSH = true` get their authorized SSH key. The previous key location in `/tmp` allowed a local user to authorize their own key for root login to the container.
+
+  - Containers with `extra.enableSSH = true` require a public key. Build them with `extra-container --ssh`, or set the environment variable `extraContainerSSHPubKey` to the path of a public key file and build with `--impure`.
+  - `extra-container --ssh` stores its key in `$XDG_RUNTIME_DIR/extra-container/ssh` if root owns `$XDG_RUNTIME_DIR`, otherwise in `/run/extra-container/ssh`.
+  - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
+  - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index b23246d8d7f4..1573a1a3a7b4 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -3,19 +3,20 @@
   lib,
   nixos-container,
   openssh,
+  e2fsprogs,
   glibcLocales,
   fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "extra-container";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "extra-container";
     repo = "extra-container";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uzuNW98yVwhG7fFpM0n9kRj38MGb4lgxz70QBcpdQh0=";
+    hash = "sha256-8xehC5x3gbni+JaYGgA6s57ZekZBmM4JQjGikj8cwKo=";
   };
 
   buildCommand = ''
@@ -24,8 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     share=$out/share/extra-container
     install $src/eval-config.nix -Dt $share
 
-    # Use existing PATH for systemctl and machinectl
-    scriptPath="export PATH=${lib.makeBinPath [ openssh ]}:\$PATH"
+    # Use existing PATH for systemctl and machinectl.
+    # e2fsprogs provides chattr, required by `nixos-container destroy`
+    scriptPath="export PATH=${
+      lib.makeBinPath [
+        openssh
+        e2fsprogs
+      ]
+    }:\$PATH"
 
     sed -i "
       s|evalConfig=.*|evalConfig=$share/eval-config.nix|
