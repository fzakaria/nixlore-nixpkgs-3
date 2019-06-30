From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Sun, 30 Jun 2019 04:34:18 +0000
Message-ID: <63916.rc298817810@nixpkgs.nixlore.dev>
In-Reply-To: <63916.rc298817705@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev> <63916.rc298817705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#discussion_r298817810
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/synapse-bt.nix b/nixos/modules/services/torrent/synapse-bt.nix
> @@ -0,0 +1,115 @@
> [...]
> +        description = ''
> +          Add the synapse-bt package, which includes a client,
> +          <command>sycli</command>, to
> +          <option>environment.systemPackages</option>.
> +        '';
> +      };
> +
> +      user = mkOption {

If it was just the config, this is definitely possible, but I'm not exactly sure how DynamicUser deals with having data outside its directory (which is needed for downloads, DynamicUser is completely private iirc). For example, I'm using a custom downloads directory and `cfg.group` on my server with this module, so it can share its folder with other programs.
