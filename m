From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Thu, 17 Dec 2026 08:35:23 +0000
Message-ID: <553735.rc4959353912@nixpkgs.nixlore.dev>
In-Reply-To: <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev> <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#discussion_r4959353912
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -186,11 +226,48 @@ rec {
> [...]
> -    mkOption {
> +    mkToggleOption {
>        default = false;
> -      example = true;
> -      description = "Whether to enable ${name}.";
> -      type = lib.types.bool;
> +      inherit name;
> +    };

```suggestion
let 
description = "whether to enable ${name};
in
    mkToggleOption {
      default = false;
      inherit  description;
    };
```
In my view, the end-user experience after a pull request should be comparable to what it was before the pull request. :)
