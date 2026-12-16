From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Wed, 16 Dec 2026 10:49:29 +0000
Message-ID: <602925.r6369293592@nixpkgs.nixlore.dev>
In-Reply-To: <602925@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#pullrequestreview-6369293592
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some optional nits, since we are touching this package. Included some comments explaining why, and the full diff below:

Optional modernisations (tested on x86_64-linux, aarch64-linux and aarch64-darwin)
```diff
diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
index 04a008c52421..a425667b36d7 100644
--- a/pkgs/by-name/be/beadwork/package.nix
+++ b/pkgs/by-name/be/beadwork/package.nix
@@ -5,6 +5,7 @@
   gitMinimal,
   nix-update-script,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -14,7 +15,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jallum";
     repo = "beadwork";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OtjWkdYtTDNmjfSWAUg0cFJ7B7pnH8lk0S+g42JvHbA=";
   };
 
@@ -30,14 +31,13 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
-    versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  doCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
   preCheck = ''
-    export HOME="$TMPDIR"
     git config --global user.email "test@test.com"
     git config --global user.name "Test"
     git config --global init.defaultBranch main
@@ -45,10 +45,10 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Git-native work management for AI coding agents";
     homepage = "https://github.com/jallum/beadwork";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "bw";
     maintainers = with lib.maintainers; [ munksgaard ];
   };
```
