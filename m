From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pcre: Skip winpthread dep
Date: Mon, 11 Nov 2019 05:36:29 +0000
Message-ID: <73195.patch.89ec69e25eec@nixpkgs.nixlore.dev>
In-Reply-To: <73195@nixpkgs.nixlore.dev>
References: <73195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73195/commits/89ec69e25eec35b64e8fd384e3ff0ef53a419cbb
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build just fine without it, maybe it was just using C++ threads
which mcfgthread provides?
---
 pkgs/development/libraries/pcre/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 2e111240758d..cf08f9893697 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -29,8 +29,6 @@ in stdenv.mkDerivation {
   ]
     ++ optional (variant != null) "--enable-${variant}";
 
-  buildInputs = optional (stdenv.hostPlatform.libc == "msvcrt") windows.mingw_w64_pthreads;
-
   # https://bugs.exim.org/show_bug.cgi?id=2173
   patches = [ ./stacksize-detection.patch ];
 
