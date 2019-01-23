From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Wed, 23 Jan 2019 19:10:45 +0000
Message-ID: <48740.rc250333161@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r250333161
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,138 @@
> [...]
> +          type = with types; nullOr (listOf attrs);
> +          default = [
> +            {
> +              name = "dummy-tuner";
> +              isDisabled = true;
> +            }
> +          ];
> +          example = [

You need to wrap this with `literalExample` and use a literal string instead of a nix value to make the docs render correctly. Same with `extraConfig`.
