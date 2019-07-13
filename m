From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Sat, 13 Jul 2019 10:30:01 +0000
Message-ID: <63916.rc303200421@nixpkgs.nixlore.dev>
In-Reply-To: <63916.patch.1da1d3097939@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev> <63916.patch.1da1d3097939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#discussion_r303200421
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/synapse-bt.nix b/nixos/modules/services/torrent/synapse-bt.nix
> @@ -0,0 +1,118 @@
> [...]
> +      buildInputs = [ pkgs.remarshal ];
> +    } ''
> +      remarshal -if json -of toml \
> +          < ${pkgs.writeText "synapse.json" (builtins.toJSON cfg.config)} \
> +          > $out
> +    '';
> +  in mkIf cfg.enable {
> +    users.users.synapse-bt = mkIf (cfg.user == "synapse-bt") { group = mkDefault "synapse-bt"; };

Shouldn't `group` be `cfg.group` here?
