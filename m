From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate DE cannot list themes
Date: Wed, 25 Dec 2019 16:57:28 +0000
Message-ID: <75445.c568915899@nixpkgs.nixlore.dev>
In-Reply-To: <75445@nixpkgs.nixlore.dev>
References: <75445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75445#issuecomment-568915899
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the function [`gtk_rc_get_theme_dir`](https://developer.gnome.org/gtk3/stable/gtk3-Resource-Files.html#gtk-rc-get-theme-dir) is used in [`mate-theme-info.c`](https://github.com/mate-desktop/mate-control-center/blob/master/capplets/common/mate-theme-info.c#L1788) to locate the system themes.

This function is returning something like `/nix/store/b3gkg5hw5xrsammcnpvdqh9digzg6hy7-gtk+3-3.24.12/share/themes`, which is not suitable for NixOS, I suppose.

If this is really true, than `$XDG_DATA_DIRS` is not being used.

How it used to work before, I do not know.
