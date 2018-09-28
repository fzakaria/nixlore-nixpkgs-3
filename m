From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Fri, 28 Sep 2018 06:59:00 +0000
Message-ID: <47159.rc221157465@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc221157151@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc221157151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r221157465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  };
> +
> +  testScript = let
> +    diffSharedFile = pkgs.writeScript "diff-shared-file" ''
> +      #!${pkgs.stdenv.shell}
> +      echo "waiting for FUSE..."
> +      sleep 10

Just fetching a file with rclone might be good enough as a test: https://rclone.org/webdav
