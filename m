From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Thu, 25 Jul 2019 05:35:59 +0000
Message-ID: <49866.rc307121667@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc307033550@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc307033550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r307121667
X-GitHub-Login: lejonet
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

Both yes and no. The main reason I force the target off in the test is to not get a bunch of errors related to daemons not being able to find their files, because they haven't been bootstrapped yet, to clutter the test output. The errors are harmless but made it significantly harder to find actual errors in the output.
