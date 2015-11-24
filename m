From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Tue, 24 Nov 2015 11:07:38 +0000
Message-ID: <11219.c159231562@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-159231562
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm  I discuss possible package improvements in irc, I sure, that these part of conversation may be interesting for you:

<pre>
11:34 < Lethalman> avn, so you have to understand where that LD_LIBRARY_PATH comes from, it might be a nixos module, in which case we may need to fix it to avoid using LD_LIBRARY_PATH
11:35 < avn> Lethalman: qtile (window-manager) wrapper export them
11:36 < Lethalman> I see
11:37 < Lethalman> avn, btw LD_LIBRARY_PATH= zathura should work
11:37 < Lethalman> avn, and someone better fix the qtile derivation to avoid LD_LIBRARY_PATH :)
11:40 < avn> Lethalman: thinking about how to fix... It accessing
libxcb and pango via cffi
11:44 < avn> Lethalman: https://github.com/NixOS/nixpkgs/blob/mast
er/pkgs/applications/window-managers/qtile/default.nix#L31
11:44 < Lethalman> avn, not that, the qtile code...
11:46 < avn> Lethalman: https://github.com/qtile/qtile/blob/develo
p/libqtile/pangocffi.py#L61 loading itself
11:47 < Lethalman> avn, perfect, replace that string with an absol
ute path :)
11:48 < Lethalman> avn, avn, gobject = ffi.dlopen('${glib}/lib/lib
gobject-2.0.so.0')
11:51 < avn> Lethalman: btw, if you start look to qtile package --
 may be you hint me any idea about improving this: https://github.
com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/qt
ile/restart_executable.patch
11:55 < avn> Lethalman: I thinking about  put  export QTILE_WRAPPER=$0 in wrapper, and use env["QTILE_WRAPPER"] for restart, so it should "catch" cases when /run/current.../bin/qtile updated, and I want to restart to new one
11:56 < Lethalman> avn, ah, that's a good idea yes
</pre>

@kamilchm any toughts about absolute paths, and restart modification?
(I can do this).

Another thing, which I don't know how to improve -- PATH and PYTHONPATH also have some stuff, related only to this qtile derivation (come from wrappers), but they taint any child process environment (like xterms)
