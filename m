From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Mon, 25 Nov 2019 16:10:23 +0000
Message-ID: <73989.rc350277804@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.0dce66a6ec4e@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.0dce66a6ec4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r350277804
X-GitHub-Login: tfc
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

The comment (most comments here)  could be substituted with a `subtest`, then even the log will contain this information.
