From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pdns-recursor: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:18:51 +0000
Message-ID: <605529.patch.31c1913af80c@nixpkgs.nixlore.dev>
In-Reply-To: <605529@nixpkgs.nixlore.dev>
References: <605529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605529/commits/31c1913af80cb70c8a5dbaa59e9267ac70c4b858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pd/pdns-recursor/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index 52991bc2fc79..317103228f8d 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
   # redact configure flags from version output to reduce closure size
   patches = [ ./version.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cargo
     rustc
@@ -59,8 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-reproducible"
     "--enable-systemd"
+    "ac_cv_path_SYSTEMCTL=${lib.getExe' systemd "systemctl"}"
     "--enable-dns-over-tls"
     "--with-boost=${boost.dev}"
+    "ac_cv_path__libcurl_config=${lib.getExe' (lib.getDev curl) "curl-config"}"
     "sysconfdir=/etc/pdns-recursor"
   ];
 
