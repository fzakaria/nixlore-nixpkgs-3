From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glusterfs service: a few fixes and improvements
Date: Wed, 27 Sep 2017 19:13:00 +0000
Message-ID: <29868.rc141440645@nixpkgs.nixlore.dev>
In-Reply-To: <29868.rc141431084@nixpkgs.nixlore.dev>
References: <29868@nixpkgs.nixlore.dev> <29868.rc141431084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29868#discussion_r141440645
X-GitHub-Login: nh2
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

@bachp Updated; I have now described both typical use cases.

I have also added a commit that changes the default to `control-group`, as you and me both think that this is the better default (from https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139311268).
