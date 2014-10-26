From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/71] importGems now accepts an attrset
Date: Sun, 26 Oct 2014 20:11:21 +0000
Message-ID: <4677.patch.b4c81a1f1509@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/b4c81a1f15094120b612ce627600ba13e11d2b1c
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index cb91d92c382b..2dd1739d49f7 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -48,7 +48,7 @@ in
   importGems = file: args:
     let
       # 1. Load set of gem names and versions from a bundix-created expression.
-      gemset = callPackage file { };
+      gemset = if (builtins.isAttrs file) then file else (callPackage file { });
       # 2. Allow gems to be overriden by providing a derivation yourself.
       config = gemset // (args gemset);
       # 3.
