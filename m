From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/rl-2705: document removal of Dux Quickshell options
Date: Fri, 18 Dec 2026 12:37:07 +0000
Message-ID: <604193.patch.b8a8c3d08d2f@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/b8a8c3d08d2fda9fc4ad12df6fb268f895ec1c63
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..0932cbc49412 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -29,6 +29,8 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- Dux 2.2 uses `dux-qt-runtime` in place of Quickshell. Remove `programs.dux-shell.quickshell.package`, `programs.dux-calendar.quickshell.package` and `services.displayManager.dux-greeter.quickshell.package` from your configuration. Each application includes the runtime dependency.
+
 - `extra-container` has been updated to 1.1.0, which changes how containers with `extra.enableSSH = true` get their authorized SSH key. The previous key location in `/tmp` allowed a local user to authorize their own key for root login to the container.
 
   - Containers with `extra.enableSSH = true` require a public key. Build them with `extra-container --ssh`, or set the environment variable `extraContainerSSHPubKey` to the path of a public key file and build with `--impure`.
