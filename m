From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 15 Dec 2019 04:17:25 +0000
Message-ID: <75680.c565776400@nixpkgs.nixlore.dev>
In-Reply-To: <75680@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#issuecomment-565776400
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what's in cjs's .pc file btw
```
Requires: gobject-2.0 >= 2.42.0
Requires.private: gobject-introspection-1.0 libffi gthread-2.0 gio-2.0 >= 2.42.0 mozjs-52 cairo cairo-gobject gthread-2.0 gio-2.0 >= 2.42.0 mozjs-52 gtk+-3.0 >= 3.14.0
```

`gobject-2.0` is in `glib` so we need to propagate that. The rest are private but they are linked against so they should be a buildInputs. I do believe, because this is a fork of gjs, it's pretty similar.
