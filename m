From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 08:43:58 +0000
Message-ID: <61312.rc284599642@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284599642
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,151 @@
> [...]
> +      '';
> +    };
> +    extraConfig = lib.options.mkOption {
> +      type = lib.types.lines;
> +      default = "";
> +      example = ''
> +        encryptiontype  AES256
> +        encryptkey  save

if the config file format stays flat like this, what about letting the user pass an attrset, and convert it to the TSM config syntax, with something similar to [`toKeyValue` from `lib/generators.nix`?](https://github.com/NixOS/nixpkgs/blob/master/lib/generators.nix#L75-L79) (with space as separator)

(see https://github.com/NixOS/rfcs/pull/42 for why)
