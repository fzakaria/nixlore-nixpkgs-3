From: "Mr-Stoneman" <Mr-Stoneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapp: 1.0.2 -> 1.2.1
Date: Sat, 26 Dec 2026 13:19:47 +0000
Message-ID: <606243.c8094016171@nixpkgs.nixlore.dev>
In-Reply-To: <606243@nixpkgs.nixlore.dev>
References: <606243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606243#issuecomment-8094016171
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226131947.SHYX2M3oOBkP72dHRjOe6dm4mRdpYylwbDhVtJNlZXM@z>

Could you try this patch?
```diff
diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
index f07a600143b9..a37012f3552a 100644
--- a/pkgs/by-name/za/zapp/package.nix
+++ b/pkgs/by-name/za/zapp/package.nix
@@ -2,6 +2,7 @@
   lib,
   udev,
   stdenv,
+  cacert,
   pkg-config,
   rustPlatform,
   fetchFromGitHub,
@@ -11,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zapp";
-  version = "1.0.2";
+  version = "1.2.1";
 
   __structuredAttrs = true;
 
@@ -19,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zsa";
     repo = "zapp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K+L8Hyw8BFyYoHGofRJrZqwTwth3Q2ypAq3uj8rO57I=";
+    hash = "sha256-S2kDRBZKqHMxnyAVeXyKMszrgYcEUWtsjCPSXstzQgU=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
-  cargoHash = "sha256-4MhPi6Ej37M+O7OE5sgzS7zhUhgawLEwxkNRSadwVcI=";
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    cacert
+  ];
+
+  cargoHash = "sha256-0+FVXlEoQgG99AuOOfS8F6NJSsyAahz8ClrH/8pDvno=";
   passthru.updateScript = nix-update-script { };
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;

```
