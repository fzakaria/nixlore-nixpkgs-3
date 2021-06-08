From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent-ps, libtorrent-ps: init at 1.1-37c9d4b
Date: Tue, 08 Jun 2021 15:26:34 +0000
Message-ID: <60982.rc647554067@nixpkgs.nixlore.dev>
In-Reply-To: <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
References: <60982@nixpkgs.nixlore.dev> <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60982#discussion_r647554067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/rtorrent/ps.nix b/pkgs/tools/networking/p2p/rtorrent/ps.nix
> @@ -0,0 +1,53 @@
> [...]
> +    };
> +  });
> +in
> +
> +rtorrent_0_9_6.overrideAttrs (o: rec {
> +  version = "1.1-${builtins.substring 0 7 ps.rev}";
> +  name = "rtorrent-ps-${version}";
> +  buildInputs = (stdenv.lib.subtractLists [ libtorrent openssl ] o.buildInputs) ++ [ libtorrent-ps openssl_1_1 ];

```suggestion
  buildInputs = (lib.subtractLists [ libtorrent openssl ] o.buildInputs) ++ [ libtorrent-ps openssl_1_1 ];
```
