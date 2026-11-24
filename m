From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] modsecurity_standalone: add updateScript
Date: Tue, 24 Nov 2026 07:01:08 +0000
Message-ID: <592450.patch.e56b611a49c3@nixpkgs.nixlore.dev>
In-Reply-To: <592450@nixpkgs.nixlore.dev>
References: <592450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592450/commits/e56b611a49c395ea014cf11a485d25df5d530f1c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modsecurity_standalone/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index 774b07c0bfb1..5bc08c4401b9 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -14,6 +14,7 @@
   lua5_5,
   perl,
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -77,7 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "-v";
   versionCheckProgram = "${placeholder "out"}/bin/mlogc";
 
+  # The upstream repository also hosts the v3 library (libmodsecurity) tags.
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^v(2\\..*)$" ]; };
+
   meta = {
+    changelog = "https://github.com/owasp-modsecurity/ModSecurity/releases/tag/${finalAttrs.src.tag}";
     description = "Open source, cross-platform web application firewall (WAF)";
     license = lib.licenses.asl20;
     homepage = "https://github.com/owasp-modsecurity/ModSecurity";
