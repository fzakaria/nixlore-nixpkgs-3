From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 11:51:40 +0000
Message-ID: <77354.rc364698692@nixpkgs.nixlore.dev>
In-Reply-To: <77354.rc364691231@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.rc364691231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364698692
X-GitHub-Login: Mic92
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

It is not really configurable in the module either so this should be fine.
