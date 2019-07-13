From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gstreamer-editing-services: disable meson auto features
Date: Sat, 13 Jul 2019 18:24:16 +0000
Message-ID: <64713.patch.09064411691f@nixpkgs.nixlore.dev>
In-Reply-To: <64713@nixpkgs.nixlore.dev>
References: <64713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64713/commits/09064411691fbfc7b0852787d125eedddacd24f2
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build break after e529ec326338f660d14fa220b8440d5613d464a0
---
 pkgs/development/libraries/gstreamer/ges/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index 61d39bc96369..1a1fb1755dd1 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
     ./fix_pkgconfig_includedir.patch
   ];
 
+  mesonAutoFeatures = "disabled";
+
   postPatch = ''
     sed -i -r -e 's/p(bad|good) = .*/p\1 = pbase/' tests/check/meson.build
   '';
