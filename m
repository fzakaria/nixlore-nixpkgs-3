From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.14 breakage tracking issue
Date: Thu, 11 Oct 2018 09:17:02 +0000
Message-ID: <31640.c428882884@nixpkgs.nixlore.dev>
In-Reply-To: <31640@nixpkgs.nixlore.dev>
References: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640#issuecomment-428882884
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no, the obvious fix isn't enough:
```diff
--- a/pkgs/os-specific/linux/amdgpu-pro/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-pro/default.nix
@@ -164,7 +164,7 @@ in stdenv.mkDerivation rec {
     done
   '';
 
-  buildInputs = [
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
     patchelf
     perl
   ];
```

It fixes the ORC problem but fails later on some incompatibilities &ndash; it's apparently too new kernel (or libdrm or something) for that driver version.
