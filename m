From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_noglu: fix build
Date: Mon, 24 Dec 2018 22:45:53 +0000
Message-ID: <52772.rc243861112@nixpkgs.nixlore.dev>
In-Reply-To: <52772.rc243861081@nixpkgs.nixlore.dev>
References: <52772@nixpkgs.nixlore.dev> <52772.rc243861081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52772#discussion_r243861112
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common.nix b/pkgs/development/compilers/llvm/common.nix
> @@ -2,7 +2,9 @@
>  
>  rec {
>    llvmBackend = platform:
> -    if platform.parsed.cpu.family == "x86" then
> +    if builtins.typeOf platform == "string" then

We could stringify our default targets before passing them to the list, then it won't be part of the public API.
