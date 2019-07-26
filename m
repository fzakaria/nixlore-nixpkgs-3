From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 26 Jul 2019 14:59:23 +0000
Message-ID: <47764.rc307782154@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r307782154
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,165 @@
> [...]
> +      symbolsFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          The path to the xkb symbols file.
> +          This is the most important file: it defines which symbol or action
> +          maps to each key and must contain a
> +          <literal>xkb_symbols { ... }</literal> block.

While testing this I noticed that this isn't correct: You need to give a named block like `xkb_symbols "layout_name" { ... }` to not have it fail. Probably the same for the other files.
