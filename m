From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 19:31:16 +0000
Message-ID: <86488.rc418998194@nixpkgs.nixlore.dev>
In-Reply-To: <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418998194
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,255 @@
> [...]
> +      {
> +        groups = [ "wheel" ];
> +        noPass = !cfg.wheelNeedsPassword;
> +      }
> +    ];
> +
> +    # TODO setenv SSH_AUTH_SOCK?
> +    security.doas.configFile = ''

Forgot to change this. Fixed soon.
