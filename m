From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Fri, 14 Apr 2017 13:23:10 +0000
Message-ID: <24786.rc111572709@nixpkgs.nixlore.dev>
In-Reply-To: <24786.patch.81fad5ab2894@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev> <24786.patch.81fad5ab2894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#discussion_r111572709
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -21,8 +21,8 @@ rec {
>    toShellPath = shell:
>      if types.shellPackage.check shell then
>        "/run/current-system/sw${shell.shellPath}"
> -    else if types.package.check shell then
> -      throw "${shell} is not a shell package"
> +    else if isString shell && types.path.check shell then

Why do we need `isString` when we have `types.path.check` here?  Also, the type of the shell option is `either shellPackage path`, so we know that both test are correct.
