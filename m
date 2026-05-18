From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:47:14 +0000
Message-ID: <513841.rc3262397510@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262397510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214714.B8u7S4VTdPyphChtNcyfzesZ_YDkyAlZpcAwKk7q0zk@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,134 @@
> [...]
> +    env.LDFLAGS = "-Wl,--copy-dt-needed-entries";
> +
> +    preConfigure = ''
> +      # Create fake os-release for build scripts
> +      mkdir -p $TMPDIR/etc
> +      echo 'ID=nixos' > $TMPDIR/etc/os-release
> +      export NIX_REDIRECTS=/etc/os-release=$TMPDIR/etc/os-release
> +    '';

```suggestion
    # Create fake os-release for build scripts
    preConfigure = ''
      mkdir -p $TMPDIR/etc
      echo 'ID=nixos' > $TMPDIR/etc/os-release
      export NIX_REDIRECTS=/etc/os-release=$TMPDIR/etc/os-release
    '';
```
