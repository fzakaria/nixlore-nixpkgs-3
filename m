From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bootvine: add kmscon.enable; bootvine: 0.2.0 -> 0.5.0
Date: Sat, 19 Dec 2026 16:40:20 +0000
Message-ID: <600978.rc4988832418@nixpkgs.nixlore.dev>
In-Reply-To: <600978.rc4987713292@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev> <600978.rc4987713292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978#discussion_r4988832418
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
> @@ -80,53 +155,93 @@ in
> [...]
> +          storePaths = [
> +            kmscon.package
> +            kmsconConfigDirectory
> +            kmsconFontsConf
> +            kmsconFontFiles
> +            (lib.getLib pkgs.fontconfig)
> +            xkbDirectory
> +            initrdSystemctl

Removed `initrdSystemctl`. The initrd already ships the whole systemd package through `initrdBin`. I also tried dropping the rest of the list, but the initrd does not follow store paths referenced from unit files: without the entries the VM test fails with `Unable to locate executable .../kmscon-10.1.3/bin/kmscon` (and the same for bootvine's own exe from the shipped unit). So kmscon, its config dir, the fonts and fonts.conf, fontconfig and the xkb dir stay.
