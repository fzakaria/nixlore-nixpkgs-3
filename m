From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Tue, 27 Sep 2016 07:41:11 +0000
Message-ID: <18822.rc80635588@nixpkgs.nixlore.dev>
In-Reply-To: <18822.patch.0d1e1b181008@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.patch.0d1e1b181008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r80635588
X-GitHub-Login: kampfschlaefer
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

I am unsure whether "enableTun" should be an explicit option or just a good example for "allowedDevices". It will probably be the primary use-case, but is it worth the special handling?
