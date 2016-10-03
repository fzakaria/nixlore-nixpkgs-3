From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge module: support specifying number of open files
Date: Mon, 03 Oct 2016 09:04:33 +0000
Message-ID: <18351.rc81513491@nixpkgs.nixlore.dev>
In-Reply-To: <18351.patch.d7712a95d34a@nixpkgs.nixlore.dev>
References: <18351@nixpkgs.nixlore.dev> <18351.patch.d7712a95d34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18351#discussion_r81513491
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -5,26 +5,36 @@ with lib;
> [...]
> +        enable = mkOption {
> +          default = false;
> +          example = true;
> +          description = "Start the Deluge daemon";
> +        };
> +
> +        openFilesLimit = mkOption {
> +          default = openFiles;

is it sensible to increase this number by default for deluge?
