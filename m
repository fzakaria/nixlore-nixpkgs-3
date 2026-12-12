From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] leancrypto: init at 1.9.1
Date: Sat, 12 Dec 2026 15:20:41 +0000
Message-ID: <601400.patch.e350e5ba16ab@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e350e5ba16ab2c1a55e247a08049c239af362a06
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152041.xjN6EI9fGAS6ALxP3gYydAofuOB4sqZ2Qq1fGRjJWNE@z>

---
 pkgs/by-name/le/leancrypto/package.nix | 86 ++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/le/leancrypto/package.nix

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
new file mode 100644
index 000000000000..570829a6feda
--- /dev/null
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  meson,
+  ninja,
+  doxygen,
+  # cert generators depend on GPL-2.0-only code, which conflicts with Apache
+  withCertGenerators ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "leancrypto";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "smuellerDD";
+    repo = "leancrypto";
+    rev = "v${version}";
+    hash = "sha256-7+GWgGJsclKUegFKByVIlQ+71AwRljUwQrsqA5r2iZQ=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postPatch = ''
+    patchShebangs addon/*.sh apps/tests/*.sh
+
+    # remove GPLv2 code that shouldn't be used for userspace builds
+    # https://github.com/smuellerDD/leancrypto/blob/8920e81b57504bf7504238bcb148f4abc12ae39b/LICENSE
+    rm internal/api/errno_private.h internal/api/errno_private-base.h
+  ''
+  # make sure we don't link this GPL-2.0-only file
+  + lib.optionalString (!withCertGenerators) ''
+    rm asn1/src/asn1_encoder_helper.c
+  '';
+
+  mesonFlags = [
+    (lib.mesonEnable "x509_generator" withCertGenerators)
+    (lib.mesonEnable "x509_csr_generator" withCertGenerators)
+    (lib.mesonEnable "pkcs7_generator" withCertGenerators)
+    (lib.mesonEnable "pkcs8_generator" withCertGenerators)
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    doxygen
+  ];
+
+  doCheck = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://leancrypto.org/";
+    description = "Lean cryptographic library usable for bare-metal environments";
+    license =
+      with lib.licenses;
+      [
+        gpl3Plus
+        gpl2Plus
+        bsd3
+        asl20
+        bsd2
+        mit
+        isc
+        unlicense
+        publicDomain
+        cc0
+      ]
+      ++ lib.optional withCertGenerators [
+        gpl2Only
+        unfree
+      ];
+    maintainers = with lib.maintainers; [
+      solomonv
+    ];
+    platforms = lib.platforms.all;
+  };
+}
