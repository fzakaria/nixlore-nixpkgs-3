From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glusterfs service: a few fixes and improvements
Date: Wed, 27 Sep 2017 18:35:45 +0000
Message-ID: <29868.rc141431084@nixpkgs.nixlore.dev>
In-Reply-To: <29868.patch.18eecae4b620@nixpkgs.nixlore.dev>
References: <29868@nixpkgs.nixlore.dev> <29868.patch.18eecae4b620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29868#discussion_r141431084
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -41,6 +41,53 @@ in
> [...]
> +
> +          glusterd spawns other daemons like gsyncd.
> +          If you want these to stop when glusterd is stopped (e.g. to ensure
> +          that NixOS config changes are reflected even for these sub-daemons),
> +          set this to 'control-group'.
> +        '';
> +        default = "process";
> +      };

Does this need to be configurable? If yes give a quick description in which cases the different modes might be useful.
