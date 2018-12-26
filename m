From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_noglu: fix build
Date: Wed, 26 Dec 2018 17:58:09 +0000
Message-ID: <52772.rc244028791@nixpkgs.nixlore.dev>
In-Reply-To: <52772.rc243861081@nixpkgs.nixlore.dev>
References: <52772@nixpkgs.nixlore.dev> <52772.rc243861081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52772#discussion_r244028791
X-GitHub-Login: Ericson2314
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

Oh that's a good point. CC @matthewbauer.
