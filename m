From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Thu, 19 Jul 2018 18:32:31 +0000
Message-ID: <34796.c406372825@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-406372825
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can create a separate `virtualbox-with-extension-package` that contains everything from `virtualbox`, plus the extension pack. All files except the extension pack can be either copied or symlinked form the original `virtualbox` package (which is built by hydra) so the build would be trivial and fast.

@xeji Tried that out - unfortunately, the path where to look is hardcoded
inside the binaries, so no luck.

> > I'm not sure what's the best way to fix that properly - a patch allowing to pass the extpack path as environment variable, and adding a wrapper package in front of virtualbox might help.
> > In case extpacks would change, we'd then only need to rebuild the wrapper, not whole virtualbox."
> That sounds like a great idea, because this would allow one to manually download the extpack file from Oracle's page and install it, right?

If I'm not mistaken, the logic to look for extpacks is in
src/VBox/Main/src-all/ExtPackManagerImpl.cpp@ExtPackManager::initExtPackManager,
loads the (hard-coded) base dir into `szBaseDir`, appends
`VBOX_EXTPACK_INSTALL_DIR`, initializes some data structure, then goes hunting
for extensions to load.

We could either watch out for a env variable being present, and use that one
when set, or probably start looking for multiple locations in $PATH style
(which would be nicer and maybe more upstream-compatible, even though we could
very easily assemble a single directory containing all extpacks using Nix).

In addition, `src/VBox/Main/src-helper-apps/VBoxExtPackHelperApp.cpp` would need
to be patched too, as it also verifies the extpacks to install are inside the
(hard-coded) base dir before doing anything. There's a comment to be strict "for
now", so maybe upstream intended to change behaviour anyhow at some point.

Thoughts? Somebody who wants to write a patch? :-D
