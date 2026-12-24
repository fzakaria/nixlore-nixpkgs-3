From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc: note Xorg 26.1 compatibility changes
Date: Thu, 24 Dec 2026 18:14:20 +0000
Message-ID: <606988.patch.2ec60175729c@nixpkgs.nixlore.dev>
In-Reply-To: <606988@nixpkgs.nixlore.dev>
References: <606988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606988/commits/2ec60175729c4dca2a8d99ec5a447c71269460c4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 57183797a509..4fbf038badc9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -4,7 +4,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- Xorg Server has been updated from 21.1 to 26.1, its first major release in five years.
+  If you use proprietary NVIDIA drivers with Xorg, review the [driver compatibility changes](#sec-release-27.05-incompatibilities) before upgrading.
 
 ## New Modules {#sec-release-27.05-new-modules}
 
@@ -97,6 +98,12 @@
 
 - `machine.shell_interact()` was removed from the NixOS test-driver. Use the [SSH backdoor instead](#sec-nixos-test-ssh-access).
 
+- Xorg Server 26.1 requires video driver ABI 28.
+  Xorg sessions may fail to start with proprietary NVIDIA drivers that lack ABI 28 support, including the 390, 470 and 535 series and 580 releases through 580.196.11.
+  If you set [](#opt-hardware.nvidia.branch) or [](#opt-hardware.nvidia.package), check that your driver supports both Xorg 26.1 and your GPU before upgrading.
+  If no compatible proprietary driver is available, consider switching to Nouveau.
+  Xorg also dropped support for Secure RPC (`SUN-DES-1`) authentication.
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 - The `services.ocis` module and the `ocis_5-bin` package have been removed because they are outdated and no longer maintained in Nixpkgs.
