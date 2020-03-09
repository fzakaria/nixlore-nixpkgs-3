From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 11:36:50 +0000
Message-ID: <82137.rc389605986@nixpkgs.nixlore.dev>
In-Reply-To: <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389605986
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +          "http://review.example.com/" or "http://example.com:8080/gerrit/" so 
> +          Gerrit can output links that point back to itself.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0:80";

I'm not entirely sure if exposing http to the internet on port 80 is ever a good idea. Is the intended usage behind some https reverse proxy? Or on an internal net?
