From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Thu, 10 Jan 2019 22:40:29 +0000
Message-ID: <45662.c453283310@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-453283310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you use `from gi.repository import Foo`, `pygobject` (well glib really) will search `GI_TYPELIB_PATH` and in each directory in the environment variable, it will try to find `Foo.typelib` file. We cannot hard-code any paths to `pygobject` because we do not know which typelibs will the user want. On the other hand, when we know which typelibs are needed, we can add their paths to the environment variable and that is exactly what `wrapGAppsHook` does. We even do it manually in code in places where wrapping is not possible like [GNOME Shell extensions](https://github.com/NixOS/nixpkgs/blob/ada7cf0c66e600f7479a7206f1677c5d5236c476/pkgs/desktops/gnome-3/extensions/system-monitor/paths_and_nonexisting_dirs.patch#L9-L10)
