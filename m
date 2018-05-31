From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python{2,3}.pkgs.gobject3 with GTK3 - not found?
Date: Thu, 31 May 2018 09:58:23 +0000
Message-ID: <39637.c393480230@nixpkgs.nixlore.dev>
In-Reply-To: <39637@nixpkgs.nixlore.dev>
References: <39637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39637#issuecomment-393480230
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I have a similar issue of python segfaulting when I try to import Gtk from gi.repository.
My script:
```
#!/usr/bin/env nix-shell
#!nix-shell -p python36Packages.pygobject3 -p gobjectIntrospection -p gtk3 -i python3

import gi
gi.require_version("Gtk", "3.0")
from gi.repository import Gtk
```
Results in `Segmentation fault` every time.
