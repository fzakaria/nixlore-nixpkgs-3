From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_custom: fix missing argument and add test
Date: Wed, 04 Apr 2018 18:40:54 +0000
Message-ID: <38034.rc179243424@nixpkgs.nixlore.dev>
In-Reply-To: <38034.rc179206816@nixpkgs.nixlore.dev>
References: <38034@nixpkgs.nixlore.dev> <38034.rc179206816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38034#discussion_r179243424
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -35,6 +35,8 @@ in {
>    extraMeta ? {},
>    # Whether to utilize the controversial import-from-derivation feature to parse the config
>    allowImportFromDerivation ? false,
> +  # ignored
> +  features ? null,

`features` has become a mandatory argument for kernels. I don't remember where it is passed as an argument, but without it evaluation fails because some other code expects to be able to pass a `features` argument. I'm not sure where that is, as I said, but this [override](https://github.com/roberth/nixpkgs/blob/b5d54b04b5e2fe3463f14c09226a351f7df9e6d4/pkgs/top-level/all-packages.nix#L13618) supports the idea.
This ignores the `features` parameter entirely, which kind of seems appropriate for a custom kernel. Of course someone could write the code to validate the custom configuration against it and expose it via `passthru` but that's not going to be part of this bugfix.
