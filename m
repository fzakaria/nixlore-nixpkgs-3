From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Tue, 27 Sep 2016 12:10:50 +0000
Message-ID: <18822.rc80676999@nixpkgs.nixlore.dev>
In-Reply-To: <18822.rc80635588@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.rc80635588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r80676999
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -368,6 +429,26 @@ in
> [...]
> +              example = [ "CAP_NET_ADMIN" "CAP_MKNOD" ];
> +              description = ''
> +                Grant additional capabilities to the container.  See the
> +                capabilities(7) and systemd-nspawn(1) man pages for more
> +                information.
> +              '';
> +            };
> +            enableTun = mkOption {

@kampfschlaefer The plan is to add more similar options later on. For example, I can imagine an `enableFuse` option, because FUSE requires access to `/dev/fuse`. Having multiple options like `containers.<name>.enable{Tun,Fuse}` that abstract over capabilities and device access make things easier for admins.

EDIT: Basically, what @Mic92 already said. 😉
