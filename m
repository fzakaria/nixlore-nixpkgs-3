From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htp: init at 1.19
Date: Mon, 28 Dec 2026 09:01:01 +0000
Message-ID: <608082.c8145054427@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082#issuecomment-8145054427
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228090101.2JEDugq_fC7ZspDAF50-JUIc2uAjAfvus7ZB68pQpfY@z>

Please apply this patch and close the thread(s) that are resolved:
```diff
diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
index 396d0280f5..6c49ab7e49 100644
--- a/pkgs/by-name/ht/htp/package.nix
+++ b/pkgs/by-name/ht/htp/package.nix
@@ -2,7 +2,7 @@ stdenv.mkDerivation (finalAttrs: {
   lib,
   stdenv,
   fetchurl,
-  runCommand,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,28 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "htp-${finalAttrs.version}";
 
   enableParallelBuilding = true;
-  makeFlags = [ "src/htp" ];
+  buildFlags = [ "src/htp" ];
 
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    make check
-    runHook postCheck
-  '';
 
-  installPhase = ''
-    runHook preInstall
-    make install-bin prefix=$out
-    runHook postInstall
-  '';
+  installTargets = [ "install-bin" ];
+  installFlags = [ "prefix=${placeholder "out"}" ];
 
-  passthru.tests.smoke = runCommand "${finalAttrs.pname}-smoke" { } ''
-    touch htp.def
-    echo '<html><body>hello</body></html>' > in.html
-    ${lib.getExe finalAttrs.finalPackage} -quiet -nodepend in.html out.html
-    grep -q '<html><body>hello</body></html>' out.html
-    touch $out
-  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
 
   meta = {
     description = "HTML pre-processor";
```
Converting to draft in the meantime.
