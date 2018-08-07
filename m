From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] perl: Respect the prefix of the C compiler
Date: Tue, 07 Aug 2018 00:02:43 +0000
Message-ID: <44583.patch.20f938e916cd@nixpkgs.nixlore.dev>
In-Reply-To: <44583@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583/commits/20f938e916cd6d9bd3ab36246fc7d73689b3a3f6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 40a70623dcb7..fd89a4be680e 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -69,7 +69,7 @@ let
     configureFlags =
       (if crossCompiling
        then [ "-Dlibpth=\"\"" "-Dglibpth=\"\"" ]
-       else [ "-de" "-Dcc=cc" ])
+       else [ "-de" "-Dcc=${stdenv.cc.targetPrefix}cc" ])
       ++ [
         "-Uinstallusrbinperl"
         "-Dinstallstyle=lib/perl5"
