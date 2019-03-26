From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Tue, 26 Mar 2019 00:24:00 +0000
Message-ID: <58173.rc268904244@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268863733@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268863733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268904244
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

I have done this and now pkexec works but only if you input the full path (e.g. `pkexec /nix/store/ddavxh7mmbmxds6wpvqws1jw34j3nldh-brillo-1.4.3/bin/brillo -A 5`) I don't know if this is how it should be
