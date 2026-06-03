From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] ruby: ruby_3_4 -> ruby_4_0
Date: Wed, 03 Jun 2026 06:03:41 +0000
Message-ID: <527421.patch.014eb9115c91@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/014eb9115c91ce952b1a96a6253cab962faea58d
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060341.XwwTj1uo_OOpAtgRwpufFV1kiE3QbQVJG2WAouMFysM@z>

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 +-
 pkgs/top-level/all-packages.nix                   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ef7f58096dcb..62d656ed4f51 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -4,7 +4,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- Ruby now defaults to 4.0. For more information, see the [official Ruby 4.0.0 release notes](https://www.ruby-lang.org/en/news/2025/12/25/ruby-4-0-0-released/).
 
 ## New Modules {#sec-release-27.05-new-modules}
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7aed8e3c32c..fb85b7351a95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4174,8 +4174,8 @@ with pkgs;
     ruby_4_0
     ;
 
-  ruby = ruby_3_4;
-  rubyPackages = rubyPackages_3_4;
+  ruby = ruby_4_0;
+  rubyPackages = rubyPackages_4_0;
 
   rubyPackages_3_4 = recurseIntoAttrs ruby_3_4.gems;
   rubyPackages_4_0 = recurseIntoAttrs ruby_4_0.gems;
