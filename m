From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] profanity: enable python and gpg support, parallel builds and enforcement of enabled features
Date: Wed, 18 Oct 2017 12:39:12 +0000
Message-ID: <30366.rc145400815@nixpkgs.nixlore.dev>
In-Reply-To: <30366.patch.7a82f81b84dd@nixpkgs.nixlore.dev>
References: <30366@nixpkgs.nixlore.dev> <30366.patch.7a82f81b84dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30366#discussion_r145400815
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16063,9 +16063,12 @@ with pkgs;
> [...]
> -    autoAwaySupport = config.profanity.autoAwaySupport or true;
> +    notifySupport       = config.profanity.notifySupport         or true;
> +    traySupport         = config.profanity.traySupport           or true;
> +    autoAwaySupport     = config.profanity.autoAwaySupport       or true;
> +    pgpSupport          = config.profanity.pgpSupport            or true;
> +    pythonPluginSupport = config.profanity.pythonPluginSupport   or true;
> +    python              = config.profanity.pythonPackage         or python3;
>    };

Can you get rid of these config options. If one wants to change an option one can just override the expression.
