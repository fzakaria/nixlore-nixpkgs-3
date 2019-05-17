From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Fri, 17 May 2019 16:09:21 +0000
Message-ID: <53901.rc285191976@nixpkgs.nixlore.dev>
In-Reply-To: <53901.patch.357d388b5ba3@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.patch.357d388b5ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r285191976
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -41,6 +47,38 @@ in {
> [...]
> +
> +    signing-key = mkOption {
> +      type = types.path;
> +      example = "/root/secure-boot/db.key";
> +      description = ''
> +        The <literal>db.key</literal> signing key, for signing EFI
> +        programs. Note: Do not pass a store path. Passing the key like
> +        <literal>signing-key = ./db.key;</literal> will copy the

Couldn't this hazard be avoided by using `toString`, i.e. `signingKey = if cfg.signed then (toString cfg.signing-key) else "/no-signing-key";`? Learned this from [this stackoverflow answer](https://stackoverflow.com/questions/43850371/when-does-a-nix-path-type-make-it-into-the-nix-store-and-when-not)
