From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: 0.19.2 -> 0.20.0
Date: Mon, 14 Dec 2026 09:18:23 +0000
Message-ID: <601250.c7693550971@nixpkgs.nixlore.dev>
In-Reply-To: <601250@nixpkgs.nixlore.dev>
References: <601250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601250#issuecomment-7693550971
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't just rely on nix-update, it won't work in many cases. Here is the correct patch:

```patch
diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
index fb01fa56bb08..f570240dca73 100644
--- a/pkgs/by-name/at/athens/package.nix
+++ b/pkgs/by-name/at/athens/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "athens";
-  version = "0.19.2";
+  version = "0.20.0";
 
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "gomods";
       repo = "athens";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-e1vV3foK9fiJeTcYcgrNUnXB3Zo6XRq9HwVnY3OuIe0=";
+      hash = "sha256-iUoe042dOt6XePKS5E12nA+9+HzFH3oZM7FSK9Qioi0=";
     };
     # Trim the patch version, not needed anyway.
     postPatch = ''
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-v1uJXiOeU4OtVHPFUgI7Lhu/AQqRcrSAH1VYo1d6EIQ=";
+  vendorHash = "sha256-yWJKaYWQg1MTms9I2iPp8xfvB4Dh7EAZutz1mxIxKY4=";
 
   env.CGO_ENABLED = "0";
   ldflags = [

```

The reason nix-update won't work here is `applyPatches`, the update must happen on `athens.src.src`, might be worth adding support for that in nix-update if that is of interest for you.
