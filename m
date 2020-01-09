From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 12:11:03 +0000
Message-ID: <77354.rc364705904@nixpkgs.nixlore.dev>
In-Reply-To: <77354.rc364691231@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.rc364691231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364705904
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

It's just always a potential source of issues if you define the same constant at multiple places and then forget to change both at some point.
But yeah, this is just a minor point.
