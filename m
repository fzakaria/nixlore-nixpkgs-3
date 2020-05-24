From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cde: add extraPackages option
Date: Sun, 24 May 2020 12:29:34 +0000
Message-ID: <87934.rc429631511@nixpkgs.nixlore.dev>
In-Reply-To: <87934.patch.3f20aa94686d@nixpkgs.nixlore.dev>
References: <87934@nixpkgs.nixlore.dev> <87934.patch.3f20aa94686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87934#discussion_r429631511
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cde.nix b/nixos/modules/services/x11/desktop-managers/cde.nix
> @@ -8,9 +8,26 @@ let
> [...]
> +
> +    extraPackages = mkOption {
> +      type = with types; listOf package;
> +      default = with pkgs; with xorg; [
> +        xclock bitmap xlsfonts xfd xrefresh xload xwininfo xdpyinfo xwd xwud
> +      ];
> +      example = literalExample ''
> +        with pkgs; with xorg; [

```suggestion
        with pkgs.xorg; [
```
