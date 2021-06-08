From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent-ps, libtorrent-ps: init at 1.1-37c9d4b
Date: Tue, 08 Jun 2021 15:26:13 +0000
Message-ID: <60982.rc647553703@nixpkgs.nixlore.dev>
In-Reply-To: <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
References: <60982@nixpkgs.nixlore.dev> <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60982#discussion_r647553703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/libtorrent/ps.nix b/pkgs/tools/networking/p2p/libtorrent/ps.nix
> @@ -0,0 +1,42 @@
> [...]
> +      sha256 = "1rvrxgb131snv9r6ksgzmd74rd9z7q46bhky0zazz7dwqqywffcp";
> +    };
> +  });
> +in
> +libtorrent_0_13_6.overrideAttrs (o: rec {
> +  version = "1.1-${builtins.substring 0 7 ps.rev}";
> +  name = "libtorrent-ps-${version}";
> +  buildInputs = (stdenv.lib.remove openssl o.buildInputs) ++ [ openssl_1_1 ];

```suggestion
  buildInputs = (lib.remove openssl o.buildInputs) ++ [ openssl_1_1 ];
```
