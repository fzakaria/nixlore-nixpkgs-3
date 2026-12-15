From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update release notes to more clearly address what breaks and how to fix
Date: Tue, 15 Dec 2026 03:23:10 +0000
Message-ID: <602624.patch.86c6020406f1@nixpkgs.nixlore.dev>
In-Reply-To: <602624@nixpkgs.nixlore.dev>
References: <602624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602624/commits/86c6020406f1a0b93976b7108676d7538eff3130
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index e5c767858f69..1a5f5c8a03be 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -27,7 +27,12 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
-- `extra-container` fixes a security issue: a local user could get their public key authorized for root SSH login to a container.
+- `extra-container` has been updated to 1.1.0, which changes how containers with `extra.enableSSH = true` get their authorized SSH key. The previous key location in `/tmp` allowed a local user to authorize their own key for root login to the container.
+
+  - Containers with `extra.enableSSH = true` require a public key. Build them with `extra-container --ssh`, or set the environment variable `extraContainerSSHPubKey` to the path of a public key file and build with `--impure`.
+  - `extra-container --ssh` stores its key in `$XDG_RUNTIME_DIR/extra-container/ssh` if root owns `$XDG_RUNTIME_DIR`, otherwise in `/run/extra-container/ssh`.
+  - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
+  - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
