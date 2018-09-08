From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Sat, 08 Sep 2018 00:55:11 +0000
Message-ID: <46062.rc216115199@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216115199
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # weird folder name.
> +    # 
> +    # So we are basically looking for the name of the AppImage drv here (without the .drv)
> +    # to predict this directory name.
> +    # 
> +    appName=$(basename -s .drv $src)
> +    mkdir -p $out/{libexec,bin,share/patchwork}
> +    cd _$appName.extracted

Since this is not a matryoshka extract, there ought to be few files extracted; in this particular case it ends up being one file, especially since you limit the type of extractions!

You can instead use globbing to `cd` into the right directory:

```
cd *-Patchwork-*.AppImage.extracted
```

It should be just as stable as grabbing the name using basename and src.

Alternatively. you can use this trick in unpackPhase:

```
ln -s $src source
${binwalk} source --quiet -D 'squashfs:.squashfs:7z x %e'
```

And `binwalk` would extract to _source.extracted. `binwalk` won't follow symlinks.
