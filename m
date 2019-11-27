From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 15:05:52 +0000
Message-ID: <73989.rc351339257@nixpkgs.nixlore.dev>
In-Reply-To: <73989.rc350277804@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.rc350277804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r351339257
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/simple.nix b/nixos/tests/nfs/simple.nix
> @@ -41,50 +41,55 @@ in
> [...]
> +      server.succeed("test -e /data/foo")
> +
> +      client2.wait_for_unit("data.mount")
> +      client2.succeed("echo bla > /data/bar")
> +      server.succeed("test -e /data/bar")
>  
>        # Test whether restarting ‘nfs-server’ works correctly.
> -      $server->succeed("systemctl restart nfs-server");

Fixed.
