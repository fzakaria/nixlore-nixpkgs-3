From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_noglu: fix build
Date: Tue, 25 Dec 2018 14:44:26 +0000
Message-ID: <52772.rc243913216@nixpkgs.nixlore.dev>
In-Reply-To: <52772.rc243861081@nixpkgs.nixlore.dev>
References: <52772@nixpkgs.nixlore.dev> <52772.rc243861081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52772#discussion_r243913216
X-GitHub-Login: jtojnar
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

I think the ability to pass platform attribute sets to `enabledTargets` is useful and convenient. We might want to move the llvm target name to `lib/platforms.nix`; it already contains gcc keys. Then we might simplify the function to
```nix
 llvmBackend = platform:
    if builtins.typeOf platform == "string" then
      platform
    else if stdenv.lib.hasAttrByPath ["llvm" "targetName" ] then
      platform.llvm.targetName
    else
      throw "Unsupported system";
```
