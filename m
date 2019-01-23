From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Wed, 23 Jan 2019 14:51:18 +0000
Message-ID: <54425.rc250225989@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250116825@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250116825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250225989
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht/builds.nix b/nixos/modules/services/misc/sr-ht/builds.nix
> @@ -0,0 +1,202 @@
> [...]
> +        default = "CHANGEME";
> +        description = ''
> +          OAuth client secret for meta.sr.ht from builds.sr.ht, register your client at
> +          meta.example.org/oauth.
> +        '';
> +      };
> +
> +      worker.user = mkOption {

Do note that `DynamicUser` is currently broken in `18.09`   (I fixed it in `master` and `18.09`)
