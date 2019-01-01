From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] aspell: remove override of name in buildOfficialDict
Date: Tue, 01 Jan 2019 13:37:38 +0000
Message-ID: <53143.patch.3bfeecb981f3@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143/commits/3bfeecb981f30db3881bcbc33436c282cd5efe7b
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name should include the version number and this is handled just fine by
buildDict.
---
 pkgs/development/libraries/aspell/dictionaries.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 1f822a116c2a..1a4be2b703f5 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -57,8 +57,6 @@ let
   buildOfficialDict =
     {language, version, filename, fullName, sha256, ...}@args:
     let buildArgs = {
-      name = "aspell-dict-${language}";
-
       shortName = "${language}-${version}";
 
       src = fetchurl {
