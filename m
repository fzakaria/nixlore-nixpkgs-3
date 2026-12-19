From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bootvine: add kmscon.enable; bootvine: 0.2.0 -> 0.5.0
Date: Sat, 19 Dec 2026 11:59:12 +0000
Message-ID: <600978.rc4987713292@nixpkgs.nixlore.dev>
In-Reply-To: <600978.patch.ab4859f0a239@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev> <600978.patch.ab4859f0a239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978#discussion_r4987713292
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219115912.scydCCyqibahtzhTVG2FvL1BU7BFSbOQP7W-jNy19EU@z>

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

not a systemd expert like the people who maintain the initrd, but i felt like systemctl can always be expected in the initrd and removed it for a test - works.

Any strong reason to keep it?
