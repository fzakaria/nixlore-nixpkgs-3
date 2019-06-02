From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualization: Options to add an extra disk in virtualbox VM
Date: Sun, 02 Jun 2019 17:56:47 +0000
Message-ID: <60246.rc289651824@nixpkgs.nixlore.dev>
In-Reply-To: <60246.rc289641871@nixpkgs.nixlore.dev>
References: <60246@nixpkgs.nixlore.dev> <60246.rc289641871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60246#discussion_r289651824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -45,6 +45,35 @@ in {
> [...]
> +        example = {
> +          label = "storage";
> +          mountPoint = "/home/demo/storage";
> +          size = 100 * 1024;
> +        };
> +        type = types.nullOr (types.submodule {
> +          options = {
> +            size = mkOption {

That battle is already lost unfortunately - there's `(baseImage,memory)Size` (both in MiB) too, and I guess, we should stay consistent with these options.
