From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Wed, 03 Mar 2021 17:21:12 +0000
Message-ID: <82729.rc586620890@nixpkgs.nixlore.dev>
In-Reply-To: <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev> <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#discussion_r586620890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -176,9 +182,21 @@ stdenv.mkDerivation {
> [...]
> +      # Move OpenCL stuff
> +      mv -t "$drivers/lib/"     \
> +        $out/lib/gallium-pipe   \
> +        $out/lib/libMesaOpenCL*
> +    fi
> +
> +    # We construct our own .icd file that contains an absolute path.
> +    rm -rf $out/etc/OpenCL

```suggestion
    rm -r $out/etc/OpenCL
```
