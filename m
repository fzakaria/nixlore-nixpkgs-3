From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Fri, 28 Sep 2018 10:19:01 +0000
Message-ID: <47159.rc221207337@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc221157151@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc221157151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r221207337
X-GitHub-Login: eqyiel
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

@Mic92 that sounds like a better solution, I'll make it happen.
