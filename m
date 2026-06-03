From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] zammad: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:43 +0000
Message-ID: <527421.patch.4f341581ab05@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/4f341581ab057bf88907f04b9c3dd25a0df45e5f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 51a2d510efd7..8b797f4fc89b 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -9,7 +9,7 @@
   bundlerEnv,
   callPackage,
   procps,
-  ruby,
+  ruby_3_4,
   postgresql,
   jq,
   moreutils,
@@ -26,6 +26,7 @@
 let
   pname = "zammad";
   version = "7.3.1";
+  ruby = ruby_3_4;
 
   src = applyPatches {
     src = fetchFromGitHub (lib.importJSON ./source.json);
