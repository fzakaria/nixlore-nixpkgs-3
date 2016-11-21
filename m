From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-24.5-mac-5.15: fixed package by adding build tools
Date: Mon, 21 Nov 2016 21:16:01 +0000
Message-ID: <20536.c262069507@nixpkgs.nixlore.dev>
In-Reply-To: <20536@nixpkgs.nixlore.dev>
References: <20536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20536#issuecomment-262069507
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis Thanks! Updated the title.

I also looked at the Travis errors and didn't understand where they came from.

One of the builds [failed on Linux](https://travis-ci.org/NixOS/nixpkgs/jobs/177117164) by timing out—presumably this isn't a problem because this package is meant for MacOS only?

The build on [OSX with XCode 7.3](https://travis-ci.org/NixOS/nixpkgs/jobs/177117165) failed because Emacs was missing X:

```
checking for libXaw... configure: error: No X toolkit could be found.
If you are sure you want Emacs compiled without an X toolkit, pass
  --with-x-toolkit=no
to configure.  Otherwise, install the development libraries for the toolkit
that you want to use (e.g. Gtk+) and re-run configure.
builder for ‘/nix/store/rkjxs75glqq3f3r3cbjqv95fmhys2lac-emacs-24.5-mac-5.15.drv’ failed with exit code 1
```

This looks like a something to do with how the build machine was configured—I don't understand why the build failed like this.
