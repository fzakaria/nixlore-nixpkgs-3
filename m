From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Wed, 24 Jul 2019 21:39:43 +0000
Message-ID: <49866.rc307033550@nixpkgs.nixlore.dev>
In-Reply-To: <49866.patch.4f0f958bf4a3@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.patch.4f0f958bf4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r307033550
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph.nix b/nixos/tests/ceph.nix
> @@ -51,6 +51,9 @@ import ./make-test.nix ({pkgs, ...}: rec {
>          enable = true;
>          daemons = [ "0" "1" ];
>        };
> +
> +      # So that we don't have to battle systemd when bootstraping
> +      systemd.targets.ceph.wantedBy = lib.mkForce [];

Does this mean bootstrapping a new cluster is tricky?
