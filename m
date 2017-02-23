From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Thu, 23 Feb 2017 23:33:10 +0000
Message-ID: <22770.rc102846690@nixpkgs.nixlore.dev>
In-Reply-To: <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r102846690
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # shipped Qt is buggy
> +    rm lib/libQt*
> +    rm -r lib/qt_plugins
> +
> +    cp -r * "$out"
> +    # Hack around lack of libtinfo in NixOS
> +    ln -s ${ncurses.out}/lib/libncursesw.so.6 $out/lib/libtinfo.so.5
> +    ln -s ${qt57.qtbase.out}/lib/qt5/plugins $out/lib/qt_plugins

```${qt57.qtbase.out}``` -> ```${qtbase.out}```
