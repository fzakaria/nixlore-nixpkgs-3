From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 31 Mar 2020 13:44:16 +0000
Message-ID: <79370.rc400924481@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r400924481
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
> @@ -1,16 +1,30 @@
> [...]
> -      for dtb in $(find ${base} -name "*.dtb" ); do
> -        outDtb=$out/$(realpath --relative-to "${base}" "$dtb")
> -        mkdir -p "$(dirname "$outDtb")"
> -        fdtoverlay -o "$outDtb" -i "$dtb" ${quotedDtbos};
> +      mkdir -p $out
> +      for dtb in $(find ${base} -name '*.dtb'); do
> +        cp $dtb $out
> +      done

It seems to me that uboot requires the same directory structure (e.g. `broadcom/*.dtb` instead of just `*.dtb`) as the kernel source. This code just copies the files into one flat directory. I propose a similar change as in `filterDTBs`:

```suggestion
      cd ${base}
      find . -type f -name '*.dtb' -print0 \
        | xargs -0 cp -v --no-preserve=mode --target-directory $out --parents
```
