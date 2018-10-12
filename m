From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NDISWrapper
Date: Fri, 12 Oct 2018 13:17:27 +0000
Message-ID: <47998.rc224779880@nixpkgs.nixlore.dev>
In-Reply-To: <47998.patch.d593c4d4c9e2@nixpkgs.nixlore.dev>
References: <47998@nixpkgs.nixlore.dev> <47998.patch.d593c4d4c9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47998#discussion_r224779880
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ndiswrapper/default.nix b/pkgs/os-specific/linux/ndiswrapper/default.nix
> @@ -26,18 +30,19 @@ stdenv.mkDerivation {
> [...]
> +  buildInputs = [ perl libelf ];
>  
> -  meta = { 
> +  meta = {
>      description = "Ndis driver wrapper for the Linux kernel";
>      homepage = https://sourceforge.net/projects/ndiswrapper;
>      license = "GPL";
> -    broken = true;

Add `platforms = [ "x86_64-linux" ];`, from the logs on aarch: 

```
/build/source/ndiswrapper/driver/ntoskernel.h:53:2: error: #error "this module is for x86 or x86_64 architectures only"
 #error "this module is for x86 or x86_64 architectures only"
```
