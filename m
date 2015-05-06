From: "Eric Merritt" <eric@afiniate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libev: Resolve build problem on OSX 10.9.5
Date: Wed, 06 May 2015 17:35:59 +0000
Message-ID: <7732.patch.1229c8b16cde@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732/commits/1229c8b16cde819c8ad426189a1f61fcf7148851
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on OSX 10.9.5 libev relies on some gnu99 specific
keywords. Explicitly setting that flag in the CFLAGS variable solves
the problem.
---
 pkgs/development/libraries/libev/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index 90cab2cc6871..7fe149959d99 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -3,6 +3,11 @@
 stdenv.mkDerivation rec {
   name = "libev-${version}";
   version="4.19";
+
+  # Clang defaults to the c11 standard witch breaks libev since
+  # it uses incompatible syntax.
+  CFLAGS = if stdenv.isDarwin then "-std=gnu99" else null;
+
   src = fetchurl {
     url = "http://dist.schmorp.de/libev/${name}.tar.gz";
     sha256 = "1jyw7qbl0spxqa0dccj9x1jsw7cj7szff43cq4acmklnra4mzz48";
