From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 08 Jun 2020 08:11:51 +0000
Message-ID: <85613.rc436524541@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r436524541
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +                $XMLRPCMountPoint = "/RPC2";		// DO NOT DELETE THIS LINE!!! DO NOT COMMENT THIS LINE!!!
> +
> +                $pathToExternals = array(
> +                  "php" 	=> ''',			// Something like /usr/bin/php. If empty, will be found in PATH.
> +                  "curl"	=> ''',			// Something like /usr/bin/curl. If empty, will be found in PATH.
> +                  "gzip"	=> ''',			// Something like /usr/bin/gzip. If empty, will be found in PATH.
> +                  "id"	=> ''',			// Something like /usr/bin/id. If empty, will be found in PATH.
> +                  "stat"	=> ''',			// Something like /usr/bin/stat. If empty, will be found in PATH.

Should we fill these to ensure that they're fetched as dependencies? Or are these dependencies optional and only required by certain plugins?
