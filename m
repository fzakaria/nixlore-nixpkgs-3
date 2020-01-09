From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 11:32:51 +0000
Message-ID: <77354.rc364691231@nixpkgs.nixlore.dev>
In-Reply-To: <77354.patch.9af8085afac6@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.patch.9af8085afac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364691231
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fresh-rss/default.nix b/pkgs/servers/web-apps/fresh-rss/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "FreshRSS";
> +    rev = version;
> +    sha256 = "0xnflvqhifk0icqqclv4qbs43x77syi3szha5mzqxf2fxyzrs358";
> +  };
> +
> +  phpConfig = writeText "constants.local.php" ''
> +  <?php
> +    safe_define('DATA_PATH', '/var/lib/fresh-rss');

It'd be nice to tie this together with the `stateDir` variable defined in the module. Or is there a need to change the directories independently from each other in the package and module?
