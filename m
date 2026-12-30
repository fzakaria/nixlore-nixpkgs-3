From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: disable pythonMetadataCheckHook
Date: Wed, 30 Dec 2026 11:11:24 +0000
Message-ID: <609393.patch.9f19fc81f571@nixpkgs.nixlore.dev>
In-Reply-To: <609393@nixpkgs.nixlore.dev>
References: <609393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609393/commits/9f19fc81f5710914190caddaea60e6fe124e9d99
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom installPhase copies the source tree instead of installing
the wheel, so no `.dist-info/METADATA` ends up in the output and the
hook fails with "No package metadata was found for inventree".
---
 pkgs/by-name/in/inventree/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 8aae928c55a8..2547e7717d34 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -296,6 +296,10 @@ python3Packages.buildPythonApplication rec {
 
       runHook postInstall
     '';
+
+  # custom installPhase doesn't install .dist-info/METADATA
+  dontCheckPythonMetadata = true;
+
   doCheck = true;
   env = {
     DJANGO_SETTINGS_MODULE = "InvenTree.settings";
