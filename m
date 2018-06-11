From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uvcvideo.dynctrl: Init
Date: Mon, 11 Jun 2018 15:38:50 +0000
Message-ID: <41737.rc194449964@nixpkgs.nixlore.dev>
In-Reply-To: <41737.rc194438704@nixpkgs.nixlore.dev>
References: <41737@nixpkgs.nixlore.dev> <41737.rc194438704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41737#discussion_r194449964
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/uvcvideo/default.nix b/nixos/modules/hardware/video/uvcvideo/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +          into your environement and register all dynamic controls from
> +          specified <command>packages</command> to the <command>uvcvideo</command> driver.
> +        '';
> +      };
> +
> +      packages = mkOption {
> +        type = types.listOf types.path;
> +        default = [];

Indeed not of much use without a value. Removed the default as well.
