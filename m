From: "Arseniy Alekseyev" <rotsor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated id3lib to avoid building its own zlib, fixes #867
Date: Tue, 27 Aug 2013 03:08:28 +0000
Message-ID: <868.patch.86d7d73aab1f@nixpkgs.nixlore.dev>
In-Reply-To: <868@nixpkgs.nixlore.dev>
References: <868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/868/commits/86d7d73aab1f2dbc1defeffe787f87337e0e4daf
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/id3lib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/id3lib/default.nix b/pkgs/development/libraries/id3lib/default.nix
index df8add774a19..4d94624ce78b 100644
--- a/pkgs/development/libraries/id3lib/default.nix
+++ b/pkgs/development/libraries/id3lib/default.nix
@@ -1,9 +1,11 @@
-{stdenv, fetchurl}:
+{stdenv, fetchurl, zlib}:
 
 stdenv.mkDerivation {
   name = "id3lib-3.8.3";
 
   patches = [ ./id3lib-3.8.3-gcc43-1.patch ];
+
+  buildInputs = [ zlib ];
   
   src = fetchurl {
     url = mirror://sourceforge/id3lib/id3lib-3.8.3.tar.gz;
