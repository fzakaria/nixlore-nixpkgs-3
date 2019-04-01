From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 14:58:59 +0000
Message-ID: <58634.rc270909798@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686223@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270909798
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
> @@ -78,6 +94,9 @@ buildGoPackage rec {
>    installPhase = ''
>      make install PREFIX="$out" -C go/src/${goPackagePath}
>      remove-references-to -t ${go} $out/lib/deepin-daemon/*
> +    wrapProgram $out/lib/deepin-daemon/dde-session-daemon \

Using `makeWrapper` as you suggested is not working. It gives an error. After adding `wrapGAppsHook` to `nativeBuildInputs` and adding the following to the `installPhase`
```
    echo makeWrapper $out/lib/deepin-daemon/dde-session-daemon "''${gappsWrapperArgs[@]}"
    makeWrapper $out/lib/deepin-daemon/dde-session-daemon "''${gappsWrapperArgs[@]}"
```
I am getting the following message:
```
makeWrapper /nix/store/d77bb9n4bk46h10dk8xz7xbyj49s5f7l-dde-daemon-3.24.1/lib/deepin-daemon/dde-session-daemon --prefix GIO_EXTRA_MODULES : /nix/store/6png1cvn0jvrzkhjrxi4nvbjsff8y8af-dconf-0.30.1-lib/lib/gio/modules --prefix GIO_EXTRA_MODULES : /nix/store/6png1cvn0jvrzkhjrxi4nvbjsff8y8af-dconf-0.30.1-lib/lib/gio/modules
dirname: unrecognized option '--prefix'
Try 'dirname --help' for more information.
mkdir: cannot create directory '': No such file or directory
```
