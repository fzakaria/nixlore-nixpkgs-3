From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Fri, 19 Jan 2018 11:01:58 +0000
Message-ID: <14164.c358934612@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-358934612
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (The dlopen call will hardly be trying to find which part of code called it.)

@vcunat Here is a blog post that says that the above is exactly what happens (section "Why does this happen?", the part with "Unless loading object has RUNPATH").
And [here](https://gist.github.com/psychon/c7625ea030e3d78f09b1a709fd2d0bc7) is a self-contained Makefile which (at least here on Fedora) reproduces the problem: With `-Wl,--disable-new-dtags` or no such option at all, my `ld` generates a `DT_RPATH` and everything works. With `-Wl,--enable-new-dtags`, the call to `dlopen` fails, with "No such file or directory", because the `DT_RUNPATH` of the executable is not used.

What else do you need to be convinced?
Could someone now please acknowledge that all `dlopen`-wrappers are (semi-)broken on NixOS?

The only fix for this bug that I see is to use RPATH instead of RUNPATH everywhere (or at least for awesome and the glib `dlopen`-wrapper).
