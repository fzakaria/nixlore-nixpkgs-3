From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/rl-2705: document removal of Dux Quickshell options
Date: Fri, 18 Dec 2026 12:37:08 +0000
Message-ID: <604193.patch.2f06354ba9fd@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/2f06354ba9fdc647c9c6b8bb5e6b33f6b035b2ec
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..40b8ceebaec2 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -29,6 +29,9 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- Dux 2.2 uses `dux-qt-runtime` instead of Quickshell.
+  Remove the obsolete options `programs.dux-shell.quickshell.package`, `programs.dux-calendar.quickshell.package`, and `services.displayManager.dux-greeter.quickshell.package` from your configuration.
+
 - `extra-container` has been updated to 1.1.0, which changes how containers with `extra.enableSSH = true` get their authorized SSH key. The previous key location in `/tmp` allowed a local user to authorize their own key for root login to the container.
 
   - Containers with `extra.enableSSH = true` require a public key. Build them with `extra-container --ssh`, or set the environment variable `extraContainerSSHPubKey` to the path of a public key file and build with `--impure`.
