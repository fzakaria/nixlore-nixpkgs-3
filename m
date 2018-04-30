From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice `.desktop` files not installed in user environment
Date: Mon, 30 Apr 2018 01:30:32 +0000
Message-ID: <34806.c385298626@nixpkgs.nixlore.dev>
In-Reply-To: <34806@nixpkgs.nixlore.dev>
References: <34806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34806#issuecomment-385298626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 6c064e6b1f3, I can see the desktop files under `~/.nix-profile/share/applications` when I install LibreOffice using `nix-env -f '<nixpkgs>' -iA libreoffice-fresh`:
```
$ la ~/.nix-profile/share/applications/ | grep libreoffice
lrwxrwxrwx  1 root root   95 Jan  1  1970 base.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/base.desktop
lrwxrwxrwx  1 root root   95 Jan  1  1970 calc.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/calc.desktop
lrwxrwxrwx  1 root root   95 Jan  1  1970 draw.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/draw.desktop
lrwxrwxrwx  1 root root   98 Jan  1  1970 impress.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/impress.desktop
lrwxrwxrwx  1 root root   95 Jan  1  1970 math.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/math.desktop
lrwxrwxrwx  1 root root   97 Jan  1  1970 qstart.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/qstart.desktop
lrwxrwxrwx  1 root root  102 Jan  1  1970 startcenter.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/startcenter.desktop
lrwxrwxrwx  1 root root   97 Jan  1  1970 writer.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/writer.desktop
lrwxrwxrwx  1 root root  101 Jan  1  1970 xsltfilter.desktop -> /nix/store/aigkflj6qimc6gl3naqwx7xk1np99ipz-libreoffice-6.0.2.1/share/applications/xsltfilter.desktop
```
I can see them in the GNOME Shell Applications menu as well.

What is missing, however, are icons. I suppose that is because the expression [replaces](https://github.com/NixOS/nixpkgs/blob/f148c5c4a1ffa353836bfd18a94d457acf83bd36/pkgs/applications/office/libreoffice/default.nix#L187) `Icon=libreofficedev6.0-`, while the files contain `Icon=libreoffice6.0-`. cc @7c6f434c
