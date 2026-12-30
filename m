From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] edn-c: init at 1.12.0
Date: Wed, 30 Dec 2026 06:01:13 +0000
Message-ID: <609301.patch.86c52a56ab15@nixpkgs.nixlore.dev>
In-Reply-To: <609301@nixpkgs.nixlore.dev>
References: <609301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609301/commits/86c52a56ab15d04c6ae62840a8a979b3915c3dba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Big Pickle
(cherry picked from commit f4648dbdcec18dcb349ef6b90f5b8edc2007a68c)
---
 pkgs/by-name/ed/edn-c/package.nix | 73 +++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ed/edn-c/package.nix

diff --git a/pkgs/by-name/ed/edn-c/package.nix b/pkgs/by-name/ed/edn-c/package.nix
new file mode 100644
index 000000000000..965ef9dd298a
--- /dev/null
+++ b/pkgs/by-name/ed/edn-c/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  docutils,
+  closureExtension ? true,
+  experimentalExtension ? false,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "edn.c";
+  version = "1.12.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DotFox";
+    repo = "edn.c";
+    tag = finalAttrs.version;
+    hash = "sha256-CWVgBXIC7vWN/7oow+ueC7JTjhwk9uYTvnS3huyyw4k=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    docutils
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "LIBDIR=${placeholder "out"}/lib"
+    "INCLUDEDIR=${placeholder "dev"}/include"
+    "PKGCONFIGDIR=${placeholder "dev"}/lib/pkgconfig"
+    "MANDIR=${placeholder "man"}/share/man"
+  ]
+  ++ lib.optional closureExtension "CLOJURE_EXTENSION=1"
+  ++ lib.optional experimentalExtension "EXPERIMENTAL_EXTENSION=1";
+
+  # `all` builds libedn.a; `shared` builds libedn.so (so `all` isn’t “all”)
+  buildFlags = [
+    "all"
+    "shared"
+    "man"
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    install -m444 -Dt "$out/share/licenses/edn.c" LICENSE
+  '';
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Fast, zero-copy EDN (Extensible Data Notation) reader and writer written in C11 with SIMD acceleration";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/DotFox/edn.c";
+    # Upstream says Windows is supported via CMake which we use GNU Make. I
+    # have no hardware to test that setup (& no interest in the effort
+    # required).
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "edn" ];
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
