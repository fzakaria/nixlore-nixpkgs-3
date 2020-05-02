From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 02 May 2020 17:08:38 +0000
Message-ID: <79370.rc418982713@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc400924481@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc400924481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r418982713
X-GitHub-Login: sorki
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

While not strictly needed it's a nice improvement, switched to your suggestion.
