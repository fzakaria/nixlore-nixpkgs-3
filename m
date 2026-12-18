From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipv6calc: 4.4.0 -> 4.4.1
Date: Fri, 18 Dec 2026 03:58:48 +0000
Message-ID: <604054.patch.322b1865e159@nixpkgs.nixlore.dev>
In-Reply-To: <604054@nixpkgs.nixlore.dev>
References: <604054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604054/commits/322b1865e159b90be929df298bbbf44dc0def112
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pbiering/ipv6calc/blob/4.4.1/ChangeLog

Drop the glibc 2.44 build fix, which upstream already includes in 4.4.1.
Note that the 4.4.1 tag still reports "4.4.0" in `ipv6calc --version`
(upstream did not bump VERSION/configure.ac), so versionCheckHook cannot
be used.

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipv6calc/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ip/ipv6calc/package.nix b/pkgs/by-name/ip/ipv6calc/package.nix
index 533ca9257a5d..801d0d3aee76 100644
--- a/pkgs/by-name/ip/ipv6calc/package.nix
+++ b/pkgs/by-name/ip/ipv6calc/package.nix
@@ -6,20 +6,19 @@
   ip2location-c,
   openssl,
   perl,
-  fetchpatch,
   libmaxminddb ? null,
   geolite-legacy ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipv6calc";
-  version = "4.4.0";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "pbiering";
     repo = "ipv6calc";
     rev = finalAttrs.version;
-    sha256 = "sha256-+u+7XdW0bS3nE5djdy7I1/NHZdXU9QKukZAvTkWsCK0=";
+    sha256 = "sha256-RN97lL+WY9jGyw/jvFnsB/7QqezW/O54hSO9WDLAPa8=";
   };
 
   buildInputs = [
@@ -31,14 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
-  patches = [
-    # fix build w/ glibc-2.44
-    (fetchpatch {
-      url = "https://github.com/pbiering/ipv6calc/commit/9b6aebd3690d93b6c2f9efa9346ec72540b1a718.patch";
-      hash = "sha256-Y/XBMWdG2/Pfr/vZ2+RGYGj2JS3mWJwQGkXnKvXHArg=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs *.sh */*.sh
     for i in {,databases/}lib/Makefile.in; do
