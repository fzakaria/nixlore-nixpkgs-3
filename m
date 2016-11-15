From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Tue, 15 Nov 2016 13:05:02 +0000
Message-ID: <20128.rc88011239@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc87696829@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc87696829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r88011239
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/stanchion.nix b/nixos/modules/services/databases/stanchion.nix
> @@ -0,0 +1,198 @@
> [...]
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.stanchion ];
> +    environment.etc."stanchion/advanced.config".text = ''
> +      [{stanchion, []}].

This is outdated, but the guide just recommends filling it in for now -- you shouldn't use advanced.config, but rather the stanchion.conf file
