From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 19:16:37 +0000
Message-ID: <86488.rc418996664@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc418946261@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc418946261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418996664
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,266 @@
> [...]
> +      default = true;
> +      description = ''
> +        Whether users of the `wheel` group must
> +        provide a password to run commands as super user via <command>doas</command>.
> +      '';
> +    };
> +
> +    configFile = mkOption {

[We conversed on IRC](https://logs.nix.samueldr.com/nixos/2020-05-02#1588446280-1588446713;) and I've decided to drop this. The reason `sudo` appears to have this  is mostly historical/for back-compat. Since this is brand-spanking-new, there's no reason to carry around historical baggage from elsewhere :)
