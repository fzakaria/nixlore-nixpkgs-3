From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: 6.18 -> 7.3
Date: Sun, 20 Dec 2026 01:13:44 +0000
Message-ID: <604885.patch.792dad3a4b38@nixpkgs.nixlore.dev>
In-Reply-To: <604885@nixpkgs.nixlore.dev>
References: <604885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604885/commits/792dad3a4b388705d584e538ab0dea60c162424f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 +-
 pkgs/top-level/linux-kernels.nix                  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8f14386ac96a..522c3726e811 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -4,7 +4,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- The default kernel package has been updated from 6.18 to 7.3. All supported kernels remain available.
 
 ## New Modules {#sec-release-27.05-new-modules}
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 447a32805225..b352b8b5576e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -693,7 +693,7 @@ in
   );
 
   packageAliases = {
-    linux_default = packages.linux_6_18;
+    linux_default = packages.linux_7_3;
     # Update this when adding the newest kernel major version!
     linux_latest = packages.linux_7_3;
   }
