From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Sat, 11 Jan 2020 15:08:19 +0000
Message-ID: <77252.rc365526197@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc364049032@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc364049032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r365526197
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,54 @@
> [...]
> +    config = mkOption {
> +      default = "";
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

I would suggest removing the default value which will force the user enter a value.
