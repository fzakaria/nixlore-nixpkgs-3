From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: problems updating to 1.3.0
Date: Sun, 15 Dec 2019 05:06:34 +0000
Message-ID: <73399.c565778648@nixpkgs.nixlore.dev>
In-Reply-To: <73399@nixpkgs.nixlore.dev>
References: <73399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73399#issuecomment-565778648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  : make[3]: *** [Makefile:623: ghb] Error 1
  : make[3]: Leaving directory '/build/HandBrake-1.3.0/build/gtk/src'
  : make[2]: *** [Makefile:445: all-recursive] Error 1
  : make[2]: Leaving directory '/build/HandBrake-1.3.0/build/gtk'
  : make[1]: *** [Makefile:377: all] Error 2
  : make[1]: Leaving directory '/build/HandBrake-1.3.0/build/gtk'
  : make: *** [../gtk/module.rules:30: gtk.build] Error 2
```

Wait, is it trying to build GTK?

Weirdly, it does not seem to require any special treatment in Arch.

https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/handbrake

```
ninja: error: loading 'build.ninja': No such file or directory
```

You will want to disable ninja setup hook using

```
dontUseNinjaBuild = true;
dontUseNinjaInstall = true;
dontUseNinjaCheck = true;
```
