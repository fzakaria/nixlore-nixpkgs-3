From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Fri, 14 Apr 2017 14:16:16 +0000
Message-ID: <24786.rc111578696@nixpkgs.nixlore.dev>
In-Reply-To: <24786.rc111572709@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev> <24786.rc111572709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#discussion_r111578696
X-GitHub-Login: abbradar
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

`path` accepts not only strings, but also derivations. Here we have already filtered derivations with `shellPath` defined (`shellPackage.check shell == true`), so now we want to handle strings that are also valid paths (start with `/`), but _not_ derivations. We'll then throw on them.
