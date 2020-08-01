From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Sat, 01 Aug 2020 19:08:42 +0000
Message-ID: <83678.rc463990807@nixpkgs.nixlore.dev>
In-Reply-To: <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463990807
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -426,6 +427,19 @@ in
>          '';
>        };
>  
> +      theme = mkOption {
> +        type = types.nullOr types.path;
> +        example = literalExample "[ pkgs.nixos-grub2-theme ]";

I was *testing* the PR before clicking the merge button, rather than only reading.

It's not accepting a list of paths, but only one path.

```suggestion
        example = literalExample "pkgs.nixos-grub2-theme";
```
