From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 26 Mar 2019 15:20:10 +0000
Message-ID: <57027.c476698737@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-476698737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits b39cddf...6ef881c build, except for GPaste, which I am taking care of now, and `arc-theme`:

```
/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/mkdir -p /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc/cinnamon
cd ./cinnamon && cp thumbnail.png /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc/cinnamon
/nix/store/8jg0hrp83vbm7gxyy3lxaqg98p0nx8r0-sassc-3.5.0/bin/sassc ./cinnamon/sass/cinnamon.scss ./cinnamon/cinnamon.css;
cd ./cinnamon && cp -R \
        common-assets \
        light-assets \
        cinnamon.css \
        /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc/cinnamon
/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/mkdir -p /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc-Dark/cinnamon
cd ./cinnamon && cp thumbnail-dark.png /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc-Dark/cinnamon/thumbnail.png
/nix/store/8jg0hrp83vbm7gxyy3lxaqg98p0nx8r0-sassc-3.5.0/bin/sassc ./cinnamon/sass/cinnamon-dark.scss ./cinnamon/cinnamon-dark.css;
cd ./cinnamon && cp -R \
        common-assets \
        dark-assets \
        /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc-Dark/cinnamon
cd ./cinnamon && cp -R \
        cinnamon-dark.css \
        /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc-Dark/cinnamon/cinnamon.css
/nix/store/d9s1kq1bnwqgxwcvv4zrc36ysnxg8gv7-coreutils-8.30/bin/mkdir -p /nix/store/ilkvj2ygv239s82z974j1j3khi8z4r17-arc-theme-20190213/share/themes/Arc/gnome-shell
/nix/store/8jg0hrp83vbm7gxyy3lxaqg98p0nx8r0-sassc-3.5.0/bin/sassc ./gnome-shell/3.32/sass/gnome-shell.scss ./gnome-shell/3.32/gnome-shell.css;
Internal Error: File to read not found or unreadable: gnome-shell/3.32/sass/gnome-shell.scss
make[3]: *** [Makefile:728: install-data-local] Error 65
make[3]: Leaving directory '/build/source/common'
make[2]: *** [Makefile:599: install-am] Error 2
make[2]: Leaving directory '/build/source/common'
make[1]: *** [Makefile:435: install-recursive] Error 1
make[1]: Leaving directory '/build/source/common'
make: *** [Makefile:360: install-recursive] Error 1
builder for '/nix/store/xyvzi2mqbdyxfcfx9jggfkhlxikg36f6-arc-theme-20190213.drv' failed with exit code 2
```
