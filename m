From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 25 Nov 2019 02:04:36 +0000
Message-ID: <73223.rc349968682@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc349884404@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc349884404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349968682
X-GitHub-Login: aanderse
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

Whenever a user can execute **and** modify its own code in NixOS it is either: a compromise on security for code ease/clarity, the user requires the ability to modify its own code (usually because of configuration, cache, etc...), or the author has maybe just hasn't thought about it. Generally we don't have the problem too much in nixpkgs because most code is immutable, and when we do have mutable code it usually falls into the category of configuration/cache that is required to be mutable.

Perhaps having those two `.php` files packaged in the nix store would make the situation more acceptable and familiar... :thinking:
