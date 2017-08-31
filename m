From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deer: simpler perl patch
Date: Thu, 31 Aug 2017 02:58:45 +0000
Message-ID: <28779.patch.6d988e5e568d@nixpkgs.nixlore.dev>
In-Reply-To: <28779@nixpkgs.nixlore.dev>
References: <28779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28779/commits/6d988e5e568d0804083d1faff2e367348d9a1072
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh-deer/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh-deer/default.nix b/pkgs/shells/zsh-deer/default.nix
index 3f39edfd9632..3fa941c08c39 100644
--- a/pkgs/shells/zsh-deer/default.nix
+++ b/pkgs/shells/zsh-deer/default.nix
@@ -14,9 +14,8 @@ in stdenv.mkDerivation {
   };
 
   prePatch = ''
-    sed -i '157s/perl/'\
-    "$(echo ${perl}/bin/perl | sed 's/\//\\\//g')"'/' \
-    deer
+    substituteInPlace deer \
+      --replace " perl " " ${perl}/bin/perl "
   '';
 
   patches = [ ./realpath.patch ];
