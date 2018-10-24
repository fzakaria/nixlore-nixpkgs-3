From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 06:25:54 +0000
Message-ID: <48960.patch.a24417219e77@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960/commits/a24417219e77e54b69fea8c87076068b6e687894
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index c120f7c9b43f..0b6f27bbbbba 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
     rev = "${version}";
     sha256 = "1cd8yq8va457iir1hlf17ksx11fx2hlb8i4jml8gj1875pizm0pk";
   };
+  patches = [
+    pkgs.fetchpatch {
+      url = "https://github.com/fmtlib/fmt/pull/916/commits/57ae5189351665715c98b3b6ca8595b30d83033f.patch";
+      sha256 = "1gy93mb1s1mq746kxj4c564k2mppqp5khqdfa6im88rv29cvrl4y";
+    }
+  ];
   nativeBuildInputs = [ cmake ];
   doCheck = true;
   # preCheckHook ensures the test binaries can find libfmt.so.5
