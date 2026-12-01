From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mod_auth_openidc: init at 2.4.20.5
Date: Tue, 01 Dec 2026 06:25:53 +0000
Message-ID: <595963.patch.0bfcfcda2425@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/0bfcfcda24250ea34c041ae9513ad7ae990b0f56
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201062553.eQFsOTxVfOvBq9xiHxGAdnXqz0Ud8orGDbmh5_F0g0s@z>

Assisted-by: ChatGPT (GPT-6)
---
 pkgs/by-name/mo/mod_auth_openidc/package.nix | 64 ++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/mo/mod_auth_openidc/package.nix

diff --git a/pkgs/by-name/mo/mod_auth_openidc/package.nix b/pkgs/by-name/mo/mod_auth_openidc/package.nix
new file mode 100644
index 000000000000..a3a5e1ff0963
--- /dev/null
+++ b/pkgs/by-name/mo/mod_auth_openidc/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libtool,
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
+  version = "2.4.20.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenIDC";
+    repo = "mod_auth_openidc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7OABctSDC3ex7t3m5inMARPZ3TDvYI4Qei3CHQnYez0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    libtool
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
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
+})
