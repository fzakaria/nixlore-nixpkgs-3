From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Thu, 07 Dec 2017 18:35:06 +0000
Message-ID: <32045.rc155604082@nixpkgs.nixlore.dev>
In-Reply-To: <32045.rc155467648@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.rc155467648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r155604082
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,92 @@
> [...]
> +        example = ''
> +          [lircd]
> +          nodaemon = False
> +        '';
> +        description = "LIRC default options (lirc_options.conf)";
> +      };
> +
> +      config = mkOption {

Thanks for review. I updated the description to clarify the option. The content is written into a file, which is passed to lircd as configuration.
