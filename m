From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htp: init at 1.19
Date: Mon, 28 Dec 2026 08:57:43 +0000
Message-ID: <608082.c8144976099@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082#issuecomment-8144976099
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please apply this patch:

```diff
diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
index 396d0280f5..8ba697b2d3 100644
--- a/pkgs/by-name/ht/htp/package.nix
+++ b/pkgs/by-name/ht/htp/package.nix
@@ -20,20 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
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
 
   passthru.tests.smoke = runCommand "${finalAttrs.pname}-smoke" { } ''
     touch htp.def
```
