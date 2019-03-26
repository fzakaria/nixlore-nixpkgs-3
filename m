From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Tue, 26 Mar 2019 00:27:06 +0000
Message-ID: <58173.rc268904798@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268863733@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268863733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268904798
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/brillo.nix b/nixos/modules/hardware/brillo.nix
> @@ -0,0 +1,26 @@
> [...]
> +        '';
> +
> +      };
> +    };
> +  };
> +
> +
> +  config = mkIf cfg.enable {

Should the polkit file be patched so that it lists the executable as something else
