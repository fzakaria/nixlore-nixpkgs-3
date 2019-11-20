From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (discussion) gnunet package: uncontrolled patching of localhost to 127.0.0.1 has sideeffects
Date: Wed, 20 Nov 2019 13:06:03 +0000
Message-ID: <73793.c555995268@nixpkgs.nixlore.dev>
In-Reply-To: <73793@nixpkgs.nixlore.dev>
References: <73793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73793#issuecomment-555995268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > * Sometimes we require /tmp to exist as a directory in the tests (https://bugs.gnunet.org/view.php?id=5893)
> > ```
> 
> Why not just respect `$TMPDIR`? https://en.wikipedia.org/wiki/TMPDIR

That's the goal more or less, but it's not that simple as we need to use the couple of directories GNUNET_TMPDIR defines (which includes $TMPDIR and also a fallback to /tmp).

> > ```
> > * a gnunet user being member of gnunet must exist (iirc, not 100% sure for test suite right now)
> > 
> > * a gnunetdns group without members must exist
> > ```
> 
> Yeah, that will not be possible in the sandbox. There is not even `/etc`, I think.
> 
> > ```
> > * as the tests have to run post install
> > ```
> 
> If they are expected to run after the package is installed to `$prefix`, it would be better to run them in `installcheck` target (see https://www.gnu.org/software/automake/manual/html_node/Standard-Targets.html).
> 
> > some of the libexec binaries must be changed (one or all of u+s, owner, group depending on which binary).
> 
> Yeah, this will not work in Nix at all. Since Nix is designed to allow unprivileged users to build packages in the Nix store, we cannot allow sticky bit to be set anywhere in `/nix/store`.
> 
> We solve it in NixOS by wrapping the necessary files in a new setuid file ([example](https://github.com/NixOS/nixpkgs/blob/39ecc2db19b2687380c8a6ab3aca97eb4c976e17/nixos/modules/services/system/dbus.nix#L87-L94)) when system tree is built (privileged operation) using NixOS modules to glue the system tree together. The [gnunet module](https://github.com/NixOS/nixpkgs/blob/39ecc2db19b2687380c8a6ab3aca97eb4c976e17/nixos/modules/services/networking/gnunet.nix) does not wrap any programs, though.

Okay, many thanks for the additional feedback. I'll have to get to work soon, but will summarize the information so far in an email later today to the other developers.
