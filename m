From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gpg:_=E7=AD=BE=E5=90=8D=E5=BB=BA=E7=AB=8B=E4=BA=8E_?= =?utf-8?q?=E6=97=A5_12=E6=9C=88/27_22:48:13_2026_CST_gpg:_=E4=BD=BF?= =?utf-8?q?=E7=94=A8_RSA_=E5=AF=86=E9=92=A5_A5E51D056C2973E4E9DB55E0F6A547?= =?utf-8?q?A869D050A3_gpg:_=E5=AE=8C=E5=A5=BD=E7=9A=84=E7=AD=BE=E5=90=8D?= =?utf-8?q?=EF=BC=8C=E6=9D=A5=E8=87=AA=E4=BA=8E_=E2=80=9CZheng_Weipeng_(zh?= =?utf-8?q?engweipeng-ctw)_<zheng.weipeng@ctw.inc>=E2=80=9D_[=E7=BB=9D?= =?utf-8?q?=E5=AF=B9]_gpg:_=E4=BA=A6=E5=8D=B3_=E2=80=9CAaron_Jheng_(aaronj?= =?utf-8?q?heng)_<wentworth@outlook.com>=E2=80=9D_[=E7=BB=9D=E5=AF=B9]_pro?= =?utf-8?q?tobuf=5F{25,27,29,30,31,32}:_fix_build_with_clang_22+?=
Date: Sun, 27 Dec 2026 02:06:12 +0000
Message-ID: <607855.patch.8f83e34d8f17@nixpkgs.nixlore.dev>
In-Reply-To: <607855@nixpkgs.nixlore.dev>
References: <607855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607855/commits/8f83e34d8f1798f60ec456877c9eec6e78b586e8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM 5.3 Flash)
---
 pkgs/development/libraries/protobuf/generic.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index a7f0fed672b0..8704d9b3ba42 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -69,6 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
       })
     ]
+    ++ lib.optionals ((lib.versionAtLeast version "25") && (lib.versionOlder version "33")) [
+      # remove a test using the HasBits<> empty initializer list ctor, which
+      # dereferences a null pointer (UB); rejected in constant evaluation by
+      # clang 22+ (CWG 2823), fixed upstream in 33.0
+      # https://github.com/protocolbuffers/protobuf/commit/5acc4899205ca70eea650c9b40f0bbbeaa901596
+      (fetchpatch {
+        url = "https://github.com/protocolbuffers/protobuf/commit/5acc4899205ca70eea650c9b40f0bbbeaa901596.patch";
+        hash = "sha256-K7EjEVaVFIR7TQjaFoeNmdo6qn8RB4GF8aupdxrunp0=";
+      })
+    ]
     ++ lib.optionals (lib.versions.major version == "29") [
       # fix temporary directory handling to avoid test failures on darwin
       # https://github.com/NixOS/nixpkgs/issues/464439
