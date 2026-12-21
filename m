From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgit2_2: init at 2.0.0
Date: Mon, 21 Dec 2026 04:12:07 +0000
Message-ID: <605333.patch.7d7ed68be8bb@nixpkgs.nixlore.dev>
In-Reply-To: <605333@nixpkgs.nixlore.dev>
References: <605333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605333/commits/7d7ed68be8bb344254a67f1b2255cccef395a99b
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/li/libgit2_2/package.nix | 100 ++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/li/libgit2_2/package.nix

diff --git a/pkgs/by-name/li/libgit2_2/package.nix b/pkgs/by-name/li/libgit2_2/package.nix
new file mode 100644
index 000000000000..f210099bcb01
--- /dev/null
+++ b/pkgs/by-name/li/libgit2_2/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  python3,
+  zlib,
+  libssh2,
+  openssl,
+  pcre2,
+  libiconv,
+  staticBuild ? stdenv.hostPlatform.isStatic,
+  llhttp,
+  withGssapi ? false,
+  krb5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libgit2";
+  version = "2.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "lib"
+    "dev"
+    "out"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "libgit2";
+    repo = "libgit2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LnQBAxITKT6aJsRVVaO1e1MOrKoTuOkFcl605bcCWoc=";
+  };
+
+  cmakeFlags = [
+    "-DUSE_REGEX=pcre2"
+    "-DUSE_HTTP_PARSER=llhttp"
+    "-DUSE_SSH=ON"
+    "-DUSE_COMPRESSION=zlib"
+    (lib.cmakeBool "USE_AUTH_NEGOTIATE" withGssapi)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!staticBuild))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isWindows [
+    "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"
+    # For ws2_32, referred to by a `*.pc` file
+    "-DCMAKE_LIBRARY_PATH=${stdenv.cc.libc}/lib"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isOpenBSD [
+    # openbsd headers fail with default c90
+    "-DCMAKE_C_STANDARD=99"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    pkg-config
+  ];
+
+  buildInputs = [
+    zlib
+    libssh2
+    openssl
+    pcre2
+    llhttp
+  ]
+  ++ lib.optional withGssapi krb5;
+
+  propagatedBuildInputs = lib.optional (!stdenv.hostPlatform.isLinux) libiconv;
+
+  doCheck = true;
+  checkPhase = ''
+    testArgs=(-v -xonline)
+
+    # slow
+    testArgs+=(-xclone::nonetwork::bad_urls)
+
+    # failed to set permissions on ...: Operation not permitted
+    testArgs+=(-xrepo::init::extended_1)
+    testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
+
+    (
+      set -x
+      ./libgit2_tests ''${testArgs[@]}
+    )
+  '';
+
+  meta = {
+    changelog = "https://github.com/libgit2/libgit2/releases/tag/${finalAttrs.src.tag}";
+    description = "Linkable library implementation of Git that you can use in your application";
+    mainProgram = "git2";
+    homepage = "https://libgit2.org/";
+    license = with lib.licenses; WITH gpl2Only gccException20;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+})
