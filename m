From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Tue, 27 Aug 2019 23:05:09 +0000
Message-ID: <64738.rc318332506@nixpkgs.nixlore.dev>
In-Reply-To: <64738.patch.182830f542ef@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.patch.182830f542ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318332506
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/magnetico.nix b/nixos/modules/services/torrent/magnetico.nix
> @@ -0,0 +1,215 @@
> [...]
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    users.users.magnetico = {
> +      description = "Magnetico daemons user";
> +      home        = dataDir;
> +      createHome  = true;

Is there a reason you can't use systemd's StateDirectory?
