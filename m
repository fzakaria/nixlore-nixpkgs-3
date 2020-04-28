From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Tue, 28 Apr 2020 11:38:58 +0000
Message-ID: <85603.rc416543561@nixpkgs.nixlore.dev>
In-Reply-To: <85603.rc416532417@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.rc416532417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r416543561
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -12,7 +25,17 @@ else if stdenv.isAarch64 then
>  else
>    throw "Unsupported architecture";
>  
> -edk2 = stdenv.mkDerivation {
> +buildStdenv = if stdenv.isDarwin then

Ok. Let's leave it like that: https://github.com/tianocore/edk2/blob/d19040804afb2bdd60f18e8aef7da78028575fe6/BaseTools/Source/C/Makefiles/header.makefile#L70
