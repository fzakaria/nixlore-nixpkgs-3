From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-extensions.silhouette: fix build
Date: Sun, 27 Dec 2026 08:38:49 +0000
Message-ID: <607960.patch.4dfbf15df923@nixpkgs.nixlore.dev>
In-Reply-To: <607960@nixpkgs.nixlore.dev>
References: <607960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607960/commits/4dfbf15df923f1577c82727f79c6e61531e40ae3
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were crashing trying to check package metadata:

```console
$ nix-build -A inkscape-extensions.silhouette
...
Executing pythonMetadataCheckPhase
No package metadata was found for inkscape-silhouette
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```

There might be a better fix for this, but I'm pretty sure this is the simplest fix.
---
 .../graphics/inkscape/extensions/silhouette/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
index ed296d119eda..f501bd4229a6 100644
--- a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
@@ -64,6 +64,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   doCheck = true;
   doInstallCheck = true;
+  dontCheckPythonMetadata = true; # The Makefile doesn't install python package metadata.
 
   installPhase = ''
     runHook preInstall
