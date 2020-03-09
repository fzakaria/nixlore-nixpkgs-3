From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:10:43 +0000
Message-ID: <81833.rc389594829@nixpkgs.nixlore.dev>
In-Reply-To: <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389594829
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +        # non-native packer, packer patching and squashfs-root destination prefix.
> +
> +        # multiarch offset one-liner using same method as AppImage
> +        # see https://gist.github.com/probonopd/a490ba3401b5ef7b881d5e603fa20c93
> +        offset=$(r2 "$src" -nn -Nqc "pfj.elf_header @ 0" |\
> +          jq 'map({(.name): .value}) | add | .shoff + (.shnum * .shentsize)')
> +
> +        echo "Uncompress $(basename "$src") of type $appimageType @ offset $offset."

```suggestion
        echo "Extracting $(basename "$src") of type $appimageType @ offset $offset."
```
