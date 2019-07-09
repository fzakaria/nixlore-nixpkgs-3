From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] palemoon: restrict platforms to x86 Linux
Date: Tue, 09 Jul 2019 11:37:01 +0000
Message-ID: <64499.patch.9a38937331c9@nixpkgs.nixlore.dev>
In-Reply-To: <64499@nixpkgs.nixlore.dev>
References: <64499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64499/commits/9a38937331c97f974a2490990e1aed3cb8b0464c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pale Moon (with official branding at least) doesn't appear to be available
for non-x86 architectures (yet), so we'll restrict the platforms to
i686 and x64 Linux.
---
 pkgs/applications/networking/browsers/palemoon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index f85ca6e430bd..c4182785e829 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -130,6 +130,6 @@ in stdenv.mkDerivation rec {
     homepage    = "https://www.palemoon.org/";
     license     = licenses.mpl20;
     maintainers = with maintainers; [ rnhmjoj AndersonTorres OPNA2608 ];
-    platforms   = platforms.linux;
+    platforms   = [ "i686-linux" "x86_64-linux" ];
   };
 }
