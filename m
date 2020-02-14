From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ! fixup restrict to i686/x86_64
Date: Fri, 14 Feb 2020 22:45:18 +0000
Message-ID: <80143.patch.7f32c5ab381d@nixpkgs.nixlore.dev>
In-Reply-To: <80143@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143/commits/7f32c5ab381dd7fbc2f425b314e1f27ef22a145e
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imports cpuid.h on gnu toolchain, that is only available on those
---
 pkgs/development/libraries/ogdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
index 2707b5fd3bb8..bbef1d8b93d6 100644
--- a/pkgs/development/libraries/ogdf/default.nix
+++ b/pkgs/development/libraries/ogdf/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.ogdf.net";
     license = licenses.gpl2;
     maintainers = [ maintainers.ianwookim ];
-    platforms = platforms.all;
+    platforms = platforms.i686 ++ platforms.x86_64;
     longDescription = ''
       OGDF stands both for Open Graph Drawing Framework (the original name) and
       Open Graph algorithms and Data structures Framework.
