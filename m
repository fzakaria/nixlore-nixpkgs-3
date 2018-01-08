From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] mate-desktop: some fixes, improvements, and new packages
Date: Mon, 08 Jan 2018 22:23:08 +0000
Message-ID: <33039.rc160271999@nixpkgs.nixlore.dev>
In-Reply-To: <33039.rc160269597@nixpkgs.nixlore.dev>
References: <33039@nixpkgs.nixlore.dev> <33039.rc160269597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33039#discussion_r160271999
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/python-caja/default.nix b/pkgs/desktops/mate/python-caja/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [
> +    gtk3
> +    caja
> +    pythonPackages.python
> +    pythonPackages.pygobject3
> +  ];
> +
> +  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];

It is working here and in other packages too.

```
$ nix-build --option build-use-chroot true -K -A mate.python-caja 2>&1 | tee /var/tmp/nix-build.log
[...]
Libraries have been installed in:
   /nix/store/72q7hql2lwwmgqm5jd3lr896mqkv53fq-python-caja-1.18.1/lib/caja/extensions-2.0
[...]

$ find . -type f -exec grep --color -nH -e 'configureFlags.*\$\$' {} +
./pkgs/desktops/mate/python-caja/default.nix:27:  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
./pkgs/desktops/mate/python-caja/default.nix~:26:  configureFlags = [ "--with-caja-extension-dir=$$out/lib/caja/extensions-2.0" ];
./pkgs/desktops/mate/caja-dropbox/default.nix:26:  configureFlags = [ "--with-caja-extension-dir=$$out/lib/caja/extensions-2.0" ];
./pkgs/desktops/mate/caja-dropbox/default.nix~:34:  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
./pkgs/desktops/mate/engrampa/default.nix:29:  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
./pkgs/desktops/mate/caja-extensions/default.nix:35:  configureFlags = [ "--with-cajadir=$$out/lib/caja/extensions-2.0" ];
./pkgs/applications/editors/emacs-modes/maude/default.nix:12:  configureFlags = "--with-lispdir=$$out/share/emacs/site-lisp";
./pkgs/applications/editors/emacs-modes/bbdb/default.nix:15:  configureFlags = "--with-package-dir=$$out/share/emacs/site-lisp";
./pkgs/development/libraries/libmtp/default.nix:17:  configureFlags = [ "--with-udev=$$bin/lib/udev" ];
```
