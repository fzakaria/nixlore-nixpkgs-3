From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Mon, 11 Nov 2019 00:15:03 +0000
Message-ID: <58121.rc344525302@nixpkgs.nixlore.dev>
In-Reply-To: <58121.patch.8628a0ecc318@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev> <58121.patch.8628a0ecc318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#discussion_r344525302
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
> @@ -0,0 +1,112 @@
> [...]
> +      default = false;
> +    };
> +
> +    installAsRemovable = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        <para>Unless you turn this on, rEFInd will install itself in

Counter-intuitively, the initial `<para>` has to be skipped, just like the final `</para>`, because the description is already wrapped in a `<para></para>` pair.
```suggestion
        Unless you turn this on, rEFInd will install itself in
```
