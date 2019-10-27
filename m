From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Sun, 27 Oct 2019 14:21:54 +0000
Message-ID: <72094.rc339345344@nixpkgs.nixlore.dev>
In-Reply-To: <72094.patch.47604c7026d0@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev> <72094.patch.47604c7026d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#discussion_r339345344
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
> @@ -0,0 +1,231 @@
> [...]
> +    $osd0->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
> +    $osd1->mustSucceed("nc -vlkN 6800 > /etc/ceph/ceph.client.admin.keyring &");
> +    $osd0->waitForOpenPort("6800");
> +    $osd1->waitForOpenPort("6800");
> +    $monA->mustSucceed(
> +      "nc 192.168.1.2 6800 < /etc/ceph/ceph.client.admin.keyring",
> +      "nc 192.168.1.3 6800 < /etc/ceph/ceph.client.admin.keyring"
> +    );

The test framework sets up a shared folder in /tmp/shared that seems simpler to use.
