From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Mon, 13 Jul 2020 21:29:41 +0000
Message-ID: <74316.rc453944558@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r453944558
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nspawn-options.nix b/nixos/tests/systemd-nspawn-options.nix
> @@ -0,0 +1,98 @@
> [...]
> +      assert "Inaccessible=/home" in conf
> +      assert "VirtualEthernetExtra=veth-host:veth-container" in conf
> +      # Fixme: overlayfs won't work on ZFS
> +      # assert "OverlayReadOnly=/lib:/usr/lib64:/lib64" in conf
> +      # assert "Overlay=+/usr::/usr" in conf
> +
> +      # Checks filesConfig, networkConfig
> +      assert "ReadOnly=false" in conf

I don't really think that we need this. As soon as some upstream options change we have to fix this test accordingly. Those kind of assertions don't belong in an integration test IMHO.
