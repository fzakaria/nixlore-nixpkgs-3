From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmediaart: doesn't build on master
Date: Wed, 09 Jan 2019 18:26:09 +0000
Message-ID: <53701.c452803016@nixpkgs.nixlore.dev>
In-Reply-To: <53701@nixpkgs.nixlore.dev>
References: <53701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53701#issuecomment-452803016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try changing [`tests/meson.build`](https://gitlab.gnome.org/GNOME/libmediaart/blob/ed015a5376f021cfeb61dc890201c68d2f11392d/tests/meson.build#L7) in the following way?

```patch
-     env: 'G_TEST_SRCDIR=' + meson.current_source_dir())
+     env: ['G_TEST_SRCDIR=' + meson.current_source_dir(), 'G_MESSAGES_DEBUG=all'])
```
