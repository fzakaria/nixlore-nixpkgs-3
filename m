From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm: Work around dependency load errors during build
Date: Thu, 19 Apr 2018 11:23:36 +0000
Message-ID: <33734.c382700048@nixpkgs.nixlore.dev>
In-Reply-To: <33734@nixpkgs.nixlore.dev>
References: <33734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33734#issuecomment-382700048
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Thanks for the hint, I wasn't aware of this package. I've switched to this now and it works fine. The only difference is that the lisp package doesn't contain the contrib modules, but that's easily fixed by following the steps at https://github.com/stumpwm/stumpwm/wiki/Modules. There is one thing that doesn't work as advertised with the nix package, though. The documentation says that "`*module-dir*` will default to `${HOME}/.stumpwm.d/contrib`". For the nix package it points to a directory in the temporary build environment, so you need to set it in your `~/.stumpwmrc` like so:

```lisp
(set-module-dir (pathname-as-directory (concat (getenv "HOME") "/.stumpwm.d/contrib")))
```

Thanks again, I'm closing this PR then!
