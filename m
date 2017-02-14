From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Tue, 14 Feb 2017 00:29:54 +0000
Message-ID: <22770.rc100934593@nixpkgs.nixlore.dev>
In-Reply-To: <22770.rc100931244@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.rc100931244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r100934593
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cp -r * "$out"
> +    # Hack around lack of libtinfo in NixOS
> +    ln -s ${ncurses.out}/lib/libncursesw.so.6 $out/lib/libtinfo.so.5
> +    ln -s ${qt57.qtbase.out}/lib/qt5/plugins $out/lib/qt_plugins
> +    ln -s ${zlib.out}/lib/libz.so.1 $out/lib/libz.so.1
> +
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      --set-rpath "${stdenv.lib.makeLibraryPath (libs ++ [ "$out" ])}" "$out/bin/fdr4"

If I do as you suggest, I get exactly this in the output:

```
$ patchelf --print-rpath fdr4
/nix/store/gs36amglhgii6i9nb7wrlps2lnvcq4f6-gcc-5.4.0-lib/lib:/nix/store/a21ahiimxzb3gc9vgdvxqlv4p4n5iph8-python-2.7.13/lib:/nix/store/36zs803khc4p017nai2xpvnim35jcq2h-qtbase-5.7.0/lib:/nix/store/000433zcc8rsks02n8w9gdjgak8xcra3-qtx11extras-5.7.0/lib:/nix/store/v6swva6d3hdj334r7n9ddl3c23snd9f1-ncurses-6.0/lib:/nix/store/80zzabd2yrz9ickskv3zz5z672h6mrv6-libX11-1.6.4/lib:/nix/store/bqkammrvcm5bn073mzs0h9c7wqyddbs2-libXft-2.3.2/lib:/nix/store/6rhawr786hmpg0lw910rna03v0gbw93j-zlib-1.2.8/lib:$out/lib
```

It doesn't seem like $out is expanded.
