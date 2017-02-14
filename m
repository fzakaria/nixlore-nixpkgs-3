From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Tue, 14 Feb 2017 00:13:55 +0000
Message-ID: <22770.rc100932377@nixpkgs.nixlore.dev>
In-Reply-To: <22770.rc100931244@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.rc100931244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r100932377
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

I do need $out in it; if I do it all at the top, $out doesn't seem to expand properly
