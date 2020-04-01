From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 01 Apr 2020 10:51:23 +0000
Message-ID: <74316.rc401526201@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc389383853@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc389383853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r401526201
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nspawn-options.nix b/nixos/tests/systemd-nspawn-options.nix
> @@ -0,0 +1,92 @@
> [...]
> +      assert "Inaccessible=/home" in conf
> +      assert "Inaccessible=/srv" in conf
> +      # assert "OverlayReadOnly=/lib:/usr/lib64:/lib64" in conf
> +      # assert "Overlay=+/usr::/usr" in conf
> +      assert "ReadOnly=false" in conf
> +
> +      assert "VirtualEthernetExtra=veth-host:veth-container" in conf
> +      assert "Private=true" in conf

It seems good to reduce amount
