From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Python 2.7: set higher priority
Date: Mon, 17 Oct 2016 14:47:37 +0000
Message-ID: <19626.patch.d8e39b8f4150@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626/commits/d8e39b8f4150d103793bb6942f59ba52b15220d4
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though Python 3 is now the default interpreter, we would like to
have `/bin/python` refer to 2 in case both 2 and 3 are installed in one
profile.

This automatically applies to python27.buildEnv as well since buildEnv
inherits the meta from Python.
---
 pkgs/development/interpreters/python/cpython/2.7/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 15b21b5bed9b..9a5ca0ee8047 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -208,5 +208,6 @@ in stdenv.mkDerivation {
       license = stdenv.lib.licenses.psfl;
       platforms = stdenv.lib.platforms.all;
       maintainers = with stdenv.lib.maintainers; [ chaoflow domenkozar ];
+      priority = 10; # In case Python 2 and 3 are in one profile, we would like to have `/bin/python` refer to 2.
     };
   }
