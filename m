From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] paperless-ngx: relax python-dateutil, don't check metadata
Date: Sat, 12 Dec 2026 15:20:03 +0000
Message-ID: <601400.patch.1d62fbd6bb0e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/1d62fbd6bb0eca5836121d0cd6573b8e97ea8210
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152003.Mbkp7JIMdDHQPxd85DvD_fGn-mnO7RCMZv9vMZPjFJg@z>

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index cd6c78b996ed..2f112dba0283 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -93,6 +93,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "imap-tools"
     "ocrmypdf"
     "filelock"
+    "python-dateutil"
   ];
 
   dependencies =
@@ -280,6 +281,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  dontCheckPythonMetadata = true;
+
   passthru = {
     frontend = callPackage ./frontend.nix {
       inherit (finalAttrs) src version;
