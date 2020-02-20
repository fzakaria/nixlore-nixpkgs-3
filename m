From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] du-dust: 0.4.4 -> 0.5.0
Date: Thu, 20 Feb 2020 03:15:17 +0000
Message-ID: <80583.rc381704487@nixpkgs.nixlore.dev>
In-Reply-To: <80583.rc381676844@nixpkgs.nixlore.dev>
References: <80583@nixpkgs.nixlore.dev> <80583.rc381676844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80583#discussion_r381704487
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dust/default.nix b/pkgs/tools/misc/dust/default.nix
> @@ -2,19 +2,21 @@
> [...]
>      repo = "dust";
>      rev = "v${version}";
> -    sha256 = "1qbh9vgdh0xmh4c78fm0rd1sgb01n656p3cr4my7ymsy81ypx9y7";
> +    sha256 = "1csv1wiag4rdjxsggsxvi4q1krbg9153pl6aaq1cpfh32x4l12lv";
> +    # Remove unicode file names which leads to different checksums on HFS+
> +    # vs. other filesystems because of unicode normalisation.
> +    extraPostFetch = ''
> +      rm -r $out/src/test_dir3/

We could also do something like this, which avoids the need for the `extraPostFetch` entirely.

```nix
sha256 = if stdenv.isDarwin then "xxx" else "yyy";
```

Looks like this is a known issue: https://github.com/NixOS/nix/issues/847
