From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Thu, 09 Apr 2020 09:56:27 +0000
Message-ID: <84792.c611441352@nixpkgs.nixlore.dev>
In-Reply-To: <84792@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#issuecomment-611441352
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our gobject-introspection patches require that the [`install_dir` for the library](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/7d7a15f978c7ff27476e984ab21e5f00a1922c5c/subprojects/shew/src/meson.build#L16) in meson is absolute. So replace it with `get_option('prefix') / pkglibdir`.
