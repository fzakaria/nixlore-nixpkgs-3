From: "Erik Ekman" <erik@kryo.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iodine: 0.8.0 -> 0.9.1
Date: Mon, 07 Dec 2026 12:42:26 +0000
Message-ID: <598749.patch.8c94d22358ed@nixpkgs.nixlore.dev>
In-Reply-To: <598749@nixpkgs.nixlore.dev>
References: <598749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598749/commits/8c94d22358edfe3ec735e863fb01037c9e46bca3
X-GitHub-Login: yarrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207124226.axDd9Q8YlOwZ_PGW8O_qkk8Y03BeWmfOkjhx61zld90@z>

Apply fix for tests to run in network sandbox
---
 nixos/tests/iodine.nix             |  2 +-
 pkgs/by-name/io/iodine/package.nix | 41 +++++++++++++++++++++++++-----
 2 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/iodine.nix b/nixos/tests/iodine.nix
index 04ed8dcfaa53..512b5364c250 100644
--- a/nixos/tests/iodine.nix
+++ b/nixos/tests/iodine.nix
@@ -46,7 +46,7 @@ in
           "f /root/pw 0666 root root - ${password}"
         ];
         environment.systemPackages = [
-          pkgs.nagiosPluginsOfficial
+          pkgs.monitoring-plugins
         ];
       };
 
diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index 081c65318655..b30175d0c1e1 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -1,29 +1,56 @@
 {
   lib,
   stdenv,
+  meson,
+  ninja,
+  pkg-config,
   fetchFromGitHub,
+  fetchpatch2,
+  libcap_ng,
+  systemd,
   zlib,
-  net-tools,
+  check,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iodine";
-  version = "0.8.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "yarrick";
     repo = "iodine";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-0vDl/F/57puugrEdOtdlpNPMF9ugO7TP3KLWo/7bP2k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vXxQqXr2qgU6eQeYjByrpG0H925yZoMfrOklqYKprXo=";
   };
 
-  buildInputs = [ zlib ];
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/yarrick/iodine/commit/82c365fb2d2d0c06b46e97796a00b91b818b5cec.patch";
+      hash = "sha256-+Fuwkj/S/UsXHvWeoLHR1J2l6Obj2aopalMvHJCTXiE=";
+    })
+  ];
 
-  env.NIX_CFLAGS_COMPILE = ''-DIFCONFIGPATH="${net-tools}/bin/" -DROUTEPATH="${net-tools}/bin/"'';
+  buildInputs = [
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap_ng
+    systemd
+  ];
 
-  installFlags = [ "prefix=\${out}" ];
+  mesonFlags = lib.optionals stdenv.hostPlatform.isLinux [
+    (lib.mesonEnable "selinux" false)
+  ];
 
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  checkInputs = [ check ];
+  doCheck = true;
   passthru.tests = {
     inherit (nixosTests) iodine;
   };
