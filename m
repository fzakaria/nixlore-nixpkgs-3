From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Sat, 29 Sep 2018 08:57:29 +0000
Message-ID: <47415.c425629094@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-425629094
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that `stack` has anything to do with this issue (more or less all it does is invoking a `nix-shell` with some options), I don't no the details of OpenGL setup but I think this error is probably related:
```
$ nix-shell -p glxinfo --run glxinfo
name of display: :0.0
Error: couldn't find RGB GLX visual or fbconfig
```
I get this on non-NixOS distro (Gentoo in this case), while on NixOs I get a proper output from `glxinfo`
