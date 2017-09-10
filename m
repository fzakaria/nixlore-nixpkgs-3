From: "Markus Mueller" <john.subscriber@markus.institute>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oprofile: 1.1.0 -> 1.2.0
Date: Sun, 10 Sep 2017 09:35:26 +0000
Message-ID: <29185.patch.79f13f19f076@nixpkgs.nixlore.dev>
In-Reply-To: <29185@nixpkgs.nixlore.dev>
References: <29185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29185/commits/79f13f19f076df4b3f8e1d31b42449ee2c481353
X-GitHub-Login: markus2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with newer gcc versions.
---
 pkgs/development/tools/profiling/oprofile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/oprofile/default.nix b/pkgs/development/tools/profiling/oprofile/default.nix
index 063b0375fc7d..4c2a7b241b7f 100644
--- a/pkgs/development/tools/profiling/oprofile/default.nix
+++ b/pkgs/development/tools/profiling/oprofile/default.nix
@@ -5,11 +5,11 @@
 assert withGUI -> qt4 != null;
 
 stdenv.mkDerivation rec {
-  name = "oprofile-1.1.0";
+  name = "oprofile-1.2.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/oprofile/${name}.tar.gz";
-    sha256 = "0v1nn38h227bgxjwqf22rjp2iqgjm4ls3gckzifks0x6w5nrlxfg";
+    sha256 = "0zd5ih6gmm1pkqavd9laa93iff7qv5jkbfjznhlyxl5p826gk5gb";
   };
 
   buildInputs = [ binutils zlib popt pkgconfig linuxHeaders libiberty_static ]
