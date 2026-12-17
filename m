From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/wezterm: init
Date: Thu, 17 Dec 2026 19:46:42 +0000
Message-ID: <599780.rc4968123690@nixpkgs.nixlore.dev>
In-Reply-To: <599780.patch.0cded3832e79@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.patch.0cded3832e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4968123690
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217194642.qT0Vk3YNVW8fSl8NloLtOavJ6KtKw5a2H6iRP5iRXik@z>

> diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +        colorScheme = mkStringOption "the used color_scheme" "FunForrest";
> +
> +        enable = lib.mkEnableOption "wezterm, a GPU-accelerated cross-platform terminal emulator";
> +
> +        package = lib.mkPackageOption pkgs "wezterm" { };
> +
> +        fontSize = mkIntOption "wezterms font_size" 10;

wezterm supports floating point `fontSize`

```suggestion
        fontSize = lib.mkOption {
          type = lib.types.number;
          default = 10;
          description = "wezterm font_size";
        };
```
