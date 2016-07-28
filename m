From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set GTKLookAndFeel in Java (Swing) applications
Date: Thu, 28 Jul 2016 12:30:12 +0000
Message-ID: <12472.c235880458@nixpkgs.nixlore.dev>
In-Reply-To: <12472@nixpkgs.nixlore.dev>
References: <12472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12472#issuecomment-235880458
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this when launching PyCharm (`nixos.idea.pycharm-community`) from Gnome. Selecting the GTK+ theme raises an error similar to the one above. Also, the default IntelliJ theme does not use the GDK scaling settings (on a HiDPI screen PyCharm will have tiny fonts and UI elements).

Both are fixed by adding the GTK+ lib path to `LD_LIBRARY_PATH`.

@bennofs PyCharm uses OpenJDK 8 and it does not depend on GTK+:

```
$ nix-env -iA nixos.idea.pycharm-community
$ nix-store -qR $(type -p pycharm-community) | grep gtk
$
```

Can we wrap OpenJDK 8 Java in a way that will add GTK+ to `LD_LIBRARY_PATH` when it's available, without making it a hard dependency? I guess that's not really how Nix works...

A way to solve this is to add override options to these kind of applications which can be used to pass GTK+ as a dependency. This way it would not be a new dependency for users that don't need it. But on the other hand the default behaviour will be crappy when running in a GTK based desktop environment.

[edit] Forgot to mention that I checked this on NixOS 16.03 stable.
