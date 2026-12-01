From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mod_auth_openidc: move to apacheHttpdPackages and update to 2.4.20.6
Date: Tue, 01 Dec 2026 06:25:57 +0000
Message-ID: <595963.patch.b0fadd4ce894@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/b0fadd4ce894b2980f239b4bbce40568db5d3829
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 pkgs/by-name/mo/mod_auth_openidc/package.nix  | 64 -------------------
 .../mod_auth_openidc/default.nix              | 63 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 69 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mod_auth_openidc/package.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75a49c3e9fdc..b525f84563b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -562,6 +562,11 @@
     githubId = 202316;
     name = "Ashik Salahudeen";
   };
+  abanksss = {
+    name = "abanksss";
+    github = "abanksss";
+    githubId = 25509383;
+  };
   abathur = {
     email = "travis.a.everett+nixpkgs@gmail.com";
     github = "abathur";
diff --git a/pkgs/by-name/mo/mod_auth_openidc/package.nix b/pkgs/by-name/mo/mod_auth_openidc/package.nix
deleted file mode 100644
index a3a5e1ff0963..000000000000
--- a/pkgs/by-name/mo/mod_auth_openidc/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  libtool,
-  apacheHttpd,
-  cjose,
-  curl,
-  jansson,
-  openssl,
-  pcre2,
-  apr,
-  aprutil,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mod_auth_openidc";
-  version = "2.4.20.5";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "OpenIDC";
-    repo = "mod_auth_openidc";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7OABctSDC3ex7t3m5inMARPZ3TDvYI4Qei3CHQnYez0=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    libtool
-  ];
-  buildInputs = [
-    apacheHttpd
-    apr
-    aprutil
-    cjose
-    curl
-    jansson
-    openssl
-    pcre2
-  ];
-
-  configureFlags = [ "--with-apxs=${apacheHttpd.dev}/bin/apxs" ];
-
-  installPhase = ''
-    runHook preInstall
-    module=$(find . -name mod_auth_openidc.so -print -quit)
-    test -n "$module"
-    install -Dm755 "$module" "$out/modules/mod_auth_openidc.so"
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "OpenID Connect authentication module for Apache HTTP Server";
-    homepage = "https://github.com/OpenIDC/mod_auth_openidc";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
new file mode 100644
index 000000000000..0dc57d0c6eb4
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  apacheHttpd,
+  cjose,
+  curl,
+  jansson,
+  openssl,
+  pcre2,
+  apr,
+  aprutil,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mod_auth_openidc";
+  version = "2.4.20.6";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenIDC";
+    repo = "mod_auth_openidc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-q4wbk1KPvUHbtDn3Cj7bfVn9x3AFqb+QUWuFDEt1MtU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    apacheHttpd
+    apr
+    aprutil
+    cjose
+    curl
+    jansson
+    openssl
+    pcre2
+  ];
+
+  configureFlags = [ "--with-apxs=${apacheHttpd.dev}/bin/apxs" ];
+
+  installPhase = ''
+    runHook preInstall
+    module=$(find . -name mod_auth_openidc.so -print -quit)
+    test -n "$module"
+    install -Dm755 "$module" "$out/modules/mod_auth_openidc.so"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "OpenID Connect authentication module for Apache HTTP Server";
+    homepage = "https://github.com/OpenIDC/mod_auth_openidc";
+    maintainers = with lib.maintainers; [ abanksss ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81d525f61952..e6a87112e76d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6449,6 +6449,7 @@ with pkgs;
     {
       inherit apacheHttpd;
       mod_auth_mellon = callPackage ../servers/http/apache-modules/mod_auth_mellon { };
+      mod_auth_openidc = callPackage ../servers/http/apache-modules/mod_auth_openidc { };
       mod_ca = callPackage ../servers/http/apache-modules/mod_ca { };
       mod_crl = callPackage ../servers/http/apache-modules/mod_crl { };
       mod_cspnonce = callPackage ../servers/http/apache-modules/mod_cspnonce { };
