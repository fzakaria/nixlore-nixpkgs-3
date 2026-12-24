From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] linux-pam: 1.7.3 -> 1.7.4
Date: Thu, 24 Dec 2026 09:42:22 +0000
Message-ID: <606832.patch.2b33207ebb81@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/2b33207ebb811f1e2b3736452a8ecdbbe8066d92
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094222.fhZ4QX5HmAUvgQ4RflaRXB5CYWPBh5AujQyUDk9v6Y0@z>

Fixes CVE-2026-137898
Closes https://github.com/NixOS/nixpkgs/issues/598181
Release notes: https://github.com/linux-pam/linux-pam/releases/tag/v1.7.4

Upstream changed how version/release date is baked into their tarballs [1].
As far as I can tell, they did partially intend to mark "unofficial" builds,
and I personally do not want to bump a release date string every update,
so release date is pinned to "nixpkgs" overriding the upstream default of
"unreleased". For tarball version, we use the package version as declared
for fetching the tarball in the first place.

[1] https://github.com/linux-pam/linux-pam/pull/1034

(cherry picked from commit 9d3c83b5814a9a22033634eadce106cfe7c36fb6)
---
 pkgs/by-name/li/linux-pam/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index c52cf94b86de..cc13017684d2 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-pam";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "linux-pam";
     repo = "linux-pam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K/LgnUNQSInQRNOxkw46yOOXhjd7zIV2T6GB1KrYZso=";
+    hash = "sha256-CttInP+/NmG2tec7AS2MKcSDRAqsCfSVrB36yswDBpg=";
   };
 
   __structuredAttrs = true;
@@ -53,7 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # patching unix_chkpwd is required as the nix store entry does not have the necessary bits
+  # .tarball-version / .release-date is used in pkg-config and manpages, and would otherwise
+  # show as "${finalAttrs.version}.0.0", failing the pkg-config version check passthru
   postPatch = ''
+    echo '${finalAttrs.version}' > .tarball-version
+    echo 'nixpkgs' > .release-date
     substituteInPlace modules/module-meson.build \
       --replace-fail "sbindir / 'unix_chkpwd'" "'/run/wrappers/bin/unix_chkpwd'"
   '';
