From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:47:27 +0000
Message-ID: <513841.rc3262398356@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262398356
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214727.xcm_iaeZlzq_p6ogQbLIE_txC-IGvNQmSMzE30_3OP0@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,134 @@
> [...]
> +      # Create fake os-release for build scripts
> +      mkdir -p $TMPDIR/etc
> +      echo 'ID=nixos' > $TMPDIR/etc/os-release
> +      export NIX_REDIRECTS=/etc/os-release=$TMPDIR/etc/os-release
> +    '';
> +
> +    cmakeFlags = [
> +      "-DSKIP_KMOD=1"

```suggestion
      (lib.cmakeBool "SKIP_KMOD" true)
```
