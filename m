From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Sat, 08 Sep 2018 01:04:46 +0000
Message-ID: <46062.rc216115624@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216115624
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # 
> +    appName=$(basename -s .drv $src)
> +    mkdir -p $out/{libexec,bin,share/patchwork}
> +    cd _$appName.extracted
> +    cp ssb-patchwork.png $out/share/patchwork/patchwork.png
> +    cp -r app/* $out/libexec/
> +    chmod a+x $out/libexec/ssb-patchwork
> +    ln -s $out/libexec/ssb-patchwork $out/bin/patchwork

(three preceeding lines)

I'm not sure `libexec` is the right folder to extract wholesale the appimage. [`libexec` includes internal binaries that are not intended to be executed directly by users or shell scripts. Applications may use a single subdirectory under `.../libexec`](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s07.html) as par the FHS. It's probably better to use `.../share/ssb-patchwork` (or `.../share/patchwork`) instead as its own owned directory for misc. purposes.
