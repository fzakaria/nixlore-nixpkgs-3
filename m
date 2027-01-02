From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: add missing path to paperless-web systemd service
Date: Sat, 02 Jan 2027 04:11:47 +0000
Message-ID: <610426.patch.12991045626f@nixpkgs.nixlore.dev>
In-Reply-To: <610426@nixpkgs.nixlore.dev>
References: <610426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610426/commits/12991045626f3814635bd9b5b5f651839a5bcca6
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wanted to try the ORC templates added in paperless-ngx 3.6.0.
With the current module, this would fail while rendering the preview
(and thus making creating OCR templates impossible):

    [2027-01-02 02:25:54,673] [DEBUG] [paperless.parsing] Execute: pdftoppm -f 1 -l 1 -r 150 -jpeg -jpegopt quality=90 -singlefile -cropbox <filename>.pdf /tmp/paperless/tmpabc123_p/page
    [2027-01-02 02:25:54,686] [WARNING] [paperless.api] Failed to render page 1 of document 1338: Unknown error running pdftoppm

Looking at the logs, the code, and the nixos module, it became apparent that the issue was the missing pdftoppm binary (from poppler-utils) in the paperless web server.

Thus, this change adds the correct path to the `paperless-web` systemd unit.
---
 nixos/modules/services/misc/paperless.nix | 1 +
 pkgs/by-name/pa/paperless-ngx/package.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 8ff9cafcbeb4..b2a41d1afa34 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -740,6 +740,7 @@ in
             # Needs to serve web page
             PrivateNetwork = false;
           };
+          path = cfg.package.runtimeDeps;
           environment = env // {
             PYTHONPATH = lib.concatStringsSep ":" (
               lib.optional (env ? PYTHONPATH) env.PYTHONPATH
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 779b73491712..0d2474b67dc6 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -34,7 +34,7 @@ let
     lib.composeManyExtensions [ defaultPythonPackageOverrides extraPythonPackageOverrides ] final prev
   );
 
-  path = lib.makeBinPath [
+  runtimeDeps = [
     ghostscript_headless
     (imagemagickBig.override { ghostscript = ghostscript_headless; })
     jbig2enc
@@ -44,6 +44,7 @@ let
     tesseract5
     poppler-utils
   ];
+  path = lib.makeBinPath runtimeDeps;
 
   # The paperless_ai want tiktoken's cl100k_base tokenizer. If not provided, they would try to download them and fail.
   # Seed tiktoken's on-disk cache instead so the tests can run and succeed offline; it keys cached files by sha1 of the download URL.
@@ -291,6 +292,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       meta = removeAttrs finalAttrs.meta [ "mainProgram" ];
     };
     inherit
+      runtimeDeps
       path
       tesseract5
       tiktokenCacheDir
