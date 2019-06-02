From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualization: Options to add an extra disk in virtualbox VM
Date: Sun, 02 Jun 2019 13:07:57 +0000
Message-ID: <60246.rc289641871@nixpkgs.nixlore.dev>
In-Reply-To: <60246.patch.d127d851736c@nixpkgs.nixlore.dev>
References: <60246@nixpkgs.nixlore.dev> <60246.patch.d127d851736c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60246#discussion_r289641871
X-GitHub-Login: ambrop72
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

I like if the option name expresses the unit when it's not obvious, so personally I'd name this option `size_MiB`. Otherwise when one sees configuration setting this it is necessary to consult the docs to know.
