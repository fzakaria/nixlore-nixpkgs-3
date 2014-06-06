From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix xpwn on Darwin and other case-insensitive file systems
Date: Fri, 06 Jun 2014 22:07:03 +0000
Message-ID: <2855.patch.af479a67b7c1@nixpkgs.nixlore.dev>
In-Reply-To: <2855@nixpkgs.nixlore.dev>
References: <2855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2855/commits/af479a67b7c11350bafa65b3f3441640a32f033c
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/xpwn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/xpwn/default.nix b/pkgs/development/mobile/xpwn/default.nix
index b248107141f5..049595c49a5a 100644
--- a/pkgs/development/mobile/xpwn/default.nix
+++ b/pkgs/development/mobile/xpwn/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation {
   };
 
   preConfigure = ''
+    rm BUILD # otherwise `mkdir build` fails on case insensitive file systems
     sed -r -i \
       -e 's/(install.*TARGET.*DESTINATION )\.\)/\1bin)/' \
       -e 's!(install.*(FILE|DIR).*DESTINATION )([^)]*)!\1share/xpwn/\3!' \
