From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Tue, 14 Feb 2017 00:16:39 +0000
Message-ID: <22770.rc100932754@nixpkgs.nixlore.dev>
In-Reply-To: <22770.rc100931082@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.rc100931082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r100932754
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    rm lib/libQt*
> +    rm -r lib/qt_plugins
> +
> +    cp -r * "$out"
> +    # Hack around lack of libtinfo in NixOS
> +    ln -s ${ncurses.out}/lib/libncursesw.so.6 $out/lib/libtinfo.so.5
> +    ln -s ${qt57.qtbase.out}/lib/qt5/plugins $out/lib/qt_plugins
> +    ln -s ${zlib.out}/lib/libz.so.1 $out/lib/libz.so.1

The ncurses one is because the binaries are linked to libtinfo, the qt_plugins one because the way the shared objects are loaded seems to be nonstandard, and this was the only way I could get it to work. I don't know why the zlib one is necessary, but I get `ldd` not found errors without it for some reason...
