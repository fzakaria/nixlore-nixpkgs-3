From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.etcd*: port to python
Date: Sun, 24 Nov 2019 10:54:35 +0000
Message-ID: <74005.rc349915972@nixpkgs.nixlore.dev>
In-Reply-To: <74005.rc349915565@nixpkgs.nixlore.dev>
References: <74005@nixpkgs.nixlore.dev> <74005.rc349915565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74005#discussion_r349915972
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/etcd-cluster.nix b/nixos/tests/etcd-cluster.nix
> @@ -129,29 +129,26 @@ in {
> [...]
> -      $node1->succeed("etcdctl set /foo/bar 'Hello degraded world'");
> -      $node1->succeed("etcdctl get /foo/bar | grep 'Hello degraded world'");
> -    };
> +    with subtest("should start etcd cluster"):
> +        node1.start()
> +        node2.start()
> +        node1.wait_for_unit("etcd.service")
> +        node2.wait_for_unit("etcd.service")

ah, we're saving one line of code.
