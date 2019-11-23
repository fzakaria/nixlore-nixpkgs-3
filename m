From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Sat, 23 Nov 2019 18:43:05 +0000
Message-ID: <73223.rc349884404@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349884404
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phpfpm.nix b/nixos/tests/phpfpm.nix
> @@ -0,0 +1,71 @@
> [...]
> +            "listen" = 9000;
> +            "pm" = "static";
> +            "pm.max_children" = 2;
> +          };
> +        };
> +      };
> +
> +      systemd.tmpfiles.rules = [

can you use the right user and groups here?
