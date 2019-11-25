From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 25 Nov 2019 00:59:54 +0000
Message-ID: <73223.rc349962259@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc349884382@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc349884382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349962259
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phpfpm.nix b/nixos/tests/phpfpm.nix
> @@ -0,0 +1,71 @@
> [...]
> +            "pm" = "static";
> +            "pm.max_children" = 2;
> +          };
> +        };
> +        site2 = {
> +          user = config.services.httpd.user;
> +          group = config.services.httpd.group;
> +          settings = {

I can include add this to the test, once I fully grasped the rest :-)
