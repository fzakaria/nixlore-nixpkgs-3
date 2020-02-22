From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling gtk3.dev fails
Date: Sat, 22 Feb 2020 19:26:03 +0000
Message-ID: <80813.c589989991@nixpkgs.nixlore.dev>
In-Reply-To: <80813@nixpkgs.nixlore.dev>
References: <80813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80813#issuecomment-589989991
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we need to pass an ldd-wrapper to gobject-introspection:

https://github.com/GNOME/gobject-introspection/blob/da27f547c39090a4ef9c912d36516d66cbbca739/meson_options.txt#L37

/cc @Ericson2314
