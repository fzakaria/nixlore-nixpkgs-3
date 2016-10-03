From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge module: support specifying number of open files
Date: Mon, 03 Oct 2016 09:15:17 +0000
Message-ID: <18351.rc81514880@nixpkgs.nixlore.dev>
In-Reply-To: <18351.rc81513491@nixpkgs.nixlore.dev>
References: <18351@nixpkgs.nixlore.dev> <18351.rc81513491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18351#discussion_r81514880
X-GitHub-Login: peterhoeg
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

That's not a bad idea.  Done.
