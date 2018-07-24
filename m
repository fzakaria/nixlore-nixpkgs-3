From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Tue, 24 Jul 2018 21:58:14 +0000
Message-ID: <44029.rc204925079@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r204925079
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    interpreter=${stdenv.glibc}/lib/ld-linux-x86-64.so.2
> +    mkdir -p $out/bin
> +
> +    for pgm in $out/opl/bin/x86-64_linux/oplrun $out/opl/bin/x86-64_linux/oplrunjava $out/opl/oplide/oplide;
> +    do
> +      patchelf --set-interpreter "$interpreter" $pgm;
> +      wrapProgram $pgm --prefix LD_LIBRARY_PATH : $out/opl/bin/x86-64_linux:${stdenv.lib.makeLibraryPath [ stdenv.cc.cc gtk2 xorg.libXtst ]} --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive;

You can use `\` to break lines and put a `libraryPath = stdenv.lib.makeLibraryPath [ ... ];` definition in a `let in` to keep the line length short:
```
fixupPhase = let libraryPath = ...
  in ''
    ...
    wrapProgram $pgm \
      --prefix LD_LIBRARY_PATH : $out/opl/bin/x86-64_linux:${libraryPath} \
      --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive;
```
