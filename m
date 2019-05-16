From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.29 -> 1.30
Date: Thu, 16 May 2019 03:10:36 +0000
Message-ID: <61317.c492899556@nixpkgs.nixlore.dev>
In-Reply-To: <61317@nixpkgs.nixlore.dev>
References: <61317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61317#issuecomment-492899556
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks glib like
```
ERROR: Error in gtkdoc helper script:
ERROR: ['gtkdoc-fixxref', '--module=glib', '--module-dir=html', '--html-dir=/nix/store/kdrclrqf90dvbkl3r3dkdgs6aspvc8fc-glib-2.60.2/share/gtk-doc/html'] failed with status 1
Traceback (most recent call last):
  File "/nix/store/lcy7vl4whbkxk3yfnhn6jmgh93g7mjbx-gtk-doc-1.30/bin/gtkdoc-fixxref", line 28, in <module>
    from gtkdoc import common, config, fixxref
  File "/nix/store/lcy7vl4whbkxk3yfnhn6jmgh93g7mjbx-gtk-doc-1.30/share/gtk-doc/python/gtkdoc/fixxref.py", line 28, in <module>
    from . import common, highlight
  File "/nix/store/lcy7vl4whbkxk3yfnhn6jmgh93g7mjbx-gtk-doc-1.30/share/gtk-doc/python/gtkdoc/highlight.py", line 28, in <module>
    from pygments import highlight
ModuleNotFoundError: No module named 'pygments'
```
See first news item https://gitlab.gnome.org/GNOME/gtk-doc/blob/GTK_DOC_1_30/NEWS#L4
> GTK-Doc is now using python-pygments to do the syntax highlighing. It is not depending on highligh or source-highligh anymore.
