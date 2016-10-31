From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services: Add Interplanetary File System service
Date: Mon, 31 Oct 2016 15:52:58 +0000
Message-ID: <20004.rc85768858@nixpkgs.nixlore.dev>
In-Reply-To: <20004.rc85669274@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev> <20004.rc85669274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004#discussion_r85768858
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "local-fs.target" ];
> +      path  = [ pkgs.ipfs pkgs.runit ];
> +
> +      preStart =
> +        ''
> +          mkdir -m 0755 -p ${cfg.dataDir}

done
