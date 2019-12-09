From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: add missing gdk-pixbuf to buildInputs
Date: Mon, 09 Dec 2019 07:03:50 +0000
Message-ID: <75321.c563094207@nixpkgs.nixlore.dev>
In-Reply-To: <75321@nixpkgs.nixlore.dev>
References: <75321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75321#issuecomment-563094207
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think I actually found a deeper issue here.
`libnotify` has the following packages in `Requires`
```
Requires: gdk-pixbuf-2.0, gio-2.0 >=  2.26.0, glib-2.0 >=  2.26.0
```
We had to add `glib` and `gdk-pixbuf` here so we could have those typelibs available, because they're required. I think we should instead add those libs to `propagatedBuildInputs`, and `mpdris2` shouldn't directly depend on `gdk-pixbuf` because it actually doesn't.
