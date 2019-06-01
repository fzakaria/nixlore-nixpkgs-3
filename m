From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ibus: binding fixes
Date: Sat, 01 Jun 2019 17:31:41 +0000
Message-ID: <62392.c497963300@nixpkgs.nixlore.dev>
In-Reply-To: <62392@nixpkgs.nixlore.dev>
References: <62392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62392#issuecomment-497963300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ echo 'with import <nixpkgs> { };
mkShell {
  buildInputs = [
    gobject-introspection
    ibus
    (python3.withPackages (p: [p.pygobject3 ibus]))
    wrapGAppsHook
  ];
}
' > ibus-typelib.nix
$ nix-shell ibus-typelib.nix --run python3
Python 3.7.3 (default, Mar 25 2019, 20:59:09)
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from gi.repository import IBus
__main__:1: PyGIWarning: IBus was imported without specifying a version first. Use gi.require_version('IBus', '1.0') before import to ensure that the right version gets loaded.
>>> IBus.LookupTable(page_size=10, cursor_pos=0, cursor_visible=True, round=True)
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
TypeError: gobject `IBusLookupTable' doesn't support property `page_size'
```
