From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 02 May 2019 03:59:25 +0000
Message-ID: <59211.rc280284028@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r280284028
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,96 @@
> [...]
> +  cfg = config.services.mautrix-whatsapp;
> +
> +  configFile = pkgs.runCommand "mautrix-whatsapp" {
> +    buildInputs = [ pkgs.mautrix-whatsapp pkgs.remarshal ];
> +    preferLocalBuild = true;
> +  } ''
> +    mkdir -p $out
> +    remarshal -if json -of yaml \

Instead of invoking ```remarshal``` directly you can use the ```json2yaml``` wrapper provided by remarshal.
