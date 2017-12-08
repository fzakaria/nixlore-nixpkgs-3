From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Fri, 08 Dec 2017 04:27:35 +0000
Message-ID: <18822.rc155701722@nixpkgs.nixlore.dev>
In-Reply-To: <18822.rc80635588@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.rc80635588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r155701722
X-GitHub-Login: nh2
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

For `/dev/fuse` you may find this info helpful: https://github.com/systemd/systemd/issues/2178#issuecomment-350168211
