From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 24 Nov 2013 08:19:39 +0000
Message-ID: <1119.c29151041@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-29151041
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this?

After some quick internet searches, [this email message](http://osdir.com/ml/libchamplain-list/2010-11/msg00005.html) says that this error will appear when one process wants to use both Gtk 2 and Gtk 3. What does this tell us? This means that if the virt-manager developers are successfully running the latest version of `virt-manager`, their dependencies must all be using Gtk 3.

In our case, the `virt-manager` Nix package is using Gtk 3 while its dependency, `gtk-vnc`, is using Gtk 2. This is the problem. We need to update the gtk-vnc Nix package. A better idea is to make a new version of this package, because other packages might need a gtk-vnc which uses Gtk 2.

I see in Bjorne's public NixPkgs fork that he is currently using "gtk-vnc v0.4.2". The [gtk-vnc project page](https://wiki.gnome.org/Projects/gtk-vnc) has a link to the [gtk-vnc Git repository](https://git.gnome.org/browse/gtk-vnc/), which has a [gtk-vnc v0.5.3 tree](https://git.gnome.org/browse/gtk-vnc/tree/?id=v0.5.3). Maybe this version of gtk-vnc is using Gtk 3. According to the [Arch Linux gtk-vnc 0.5.2-2 package](https://www.archlinux.org/packages/extra/i686/gtk-vnc/), Gtk 3 is a dependency the 0.5 version.

In summary, my opinion is that we must make a new Nix package, named `gtkvnc5`. Then, we must upgrade the `virt-manager` expression's dependency to `gtkvnc5`.

I can't find build instructions for gtk-vnc, so my attempt to upgrade this package will be rough. The [Arch Linux build script](https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/gtk-vnc) has some ideas, if we need inspiration. I tried to make the "gtkvnc5" package by cloning the default Nix expression, but I can't figure out how to test it. It seemed to build ok, but when I changed the `virt-manager` Nix expression to use `gtkvnc5`, I received the same build error about Gtk 2 and Gtk 3. I'm stuck.
