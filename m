From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 19:57:39 +0000
Message-ID: <86488.rc419000930@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc418998194@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc418998194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r419000930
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

And to address that TODO just above, I've opted to add `setenv { SSH_AUTH_SOCK }` to every rule by default, which closely follows what `sudo`'s module does (though in a less-pretty manner). Still open for debate on this approach, though.

If a user doesn't want to allow `SSH_AUTH_SOCK`, they need to either 1) `setEnv = [ "-SSH_AUTH_SOCK" ]`; or 2) `extraConfig = ''some rules that don't have "setenv { SSH_AUTH_SOCK }" here'';`.
