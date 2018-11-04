From: "hawkowl" <hawkowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.6 -> 0.33.8
Date: Sun, 04 Nov 2018 03:35:59 +0000
Message-ID: <49604.rc230574626@nixpkgs.nixlore.dev>
In-Reply-To: <49604.rc230574617@nixpkgs.nixlore.dev>
References: <49604@nixpkgs.nixlore.dev> <49604.rc230574617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49604#discussion_r230574626
X-GitHub-Login: hawkowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -26,30 +28,55 @@ let
> [...]
> +    twisted
> +    unpaddedbase64
> +  ] ++ lib.optional enableSystemd systemd;
>  
> -  # Checks fail because of Tox.
> -  doCheck = false;
> +  doCheck = true;
> +  checkPhase = "PYTHONPATH=. trial test";

(and will also do the right thing if `python` is 3.6 or so on a multi-python system)
