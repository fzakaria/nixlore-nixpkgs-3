From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Tue, 27 Sep 2016 08:39:07 +0000
Message-ID: <18822.rc80644270@nixpkgs.nixlore.dev>
In-Reply-To: <18822.rc80635588@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev> <18822.rc80635588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#discussion_r80644270
X-GitHub-Login: Mic92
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

It hides implementation details, people might don't know what is needed in order to use tun devices inside a container. Therefor it improves usability. As it only describe the semantics, in future more options might be required to enable tun devices container. In this respect it is comparable to systemd's hardening flags: PrivateDevices=true creates a private `/dev` with `/dev/null`, `/dev/zero` and `/dev/random`. However in future this list can be extended without breaking the semantic.
