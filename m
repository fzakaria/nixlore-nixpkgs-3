From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcowsay: Init at 1.5
Date: Mon, 03 Feb 2020 18:46:50 +0000
Message-ID: <79024.rc374274458@nixpkgs.nixlore.dev>
In-Reply-To: <79024.patch.3acc2a638ab5@nixpkgs.nixlore.dev>
References: <79024@nixpkgs.nixlore.dev> <79024.patch.3acc2a638ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79024#discussion_r374274458
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xcowsay/default.nix b/pkgs/games/xcowsay/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://www.nickg.me.uk/files/xcowsay-${version}.tar.gz";
> +    sha256 = "0pyaa062z1ag26dhkm1yzp2hivnlmhlpqn5xg7mx9r1m652mm91y";
> +  };
> +
> +  buildInputs = [ dbus dbus-glib gtk3 ];
> +  nativeBuildInputs = [ makeWrapper pkg-config ];

We need `wrapGAppsHook` to be able to load images using `gdk-pixbuf`.

```ShellSession
$ env GDK_PIXBUF_MODULE_FILE= result/bin/xcowsay "foo"
Failed to load cow image: /nix/store/6qffdpj5j3dhz14bjhgcvnmmsnbm67av-xcowsay-1.5/share/xcowsay/cow_med.png
```
