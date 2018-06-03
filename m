From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] base-compat: Add missing build tool dependency
Date: Sun, 03 Jun 2018 16:55:32 +0000
Message-ID: <41420.patch.242ca11b03e9@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420/commits/242ca11b03e9540c91a696da1db3d0fd45446865
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 812711ddcb57..6e582454e9ce 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1101,6 +1101,9 @@ self: super: {
   hspec-core = self.hspec-core_2_5_1;
   hspec-discover = self.hspec-discover_2_5_1;
   hspec-smallcheck = self.hspec-smallcheck_0_5_2;
+
+  # The build-tool-depends this hacks around has been added on master.
+  base-compat = addTestToolDepend super.base-compat self.hspec-discover;
 }
 
 //
