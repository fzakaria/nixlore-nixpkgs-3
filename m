From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm: Work around dependency load errors during build
Date: Thu, 19 Apr 2018 13:31:56 +0000
Message-ID: <33734.c382736459@nixpkgs.nixlore.dev>
In-Reply-To: <33734@nixpkgs.nixlore.dev>
References: <33734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33734#issuecomment-382736459
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The documentation says that "`*module-dir*` will default to `${HOME}/.stumpwm.d/contrib`". For the nix package it points to a directory in the temporary build environment, so you need to set it in your `~/.stumpwmrc` like so:
>
>```lisp
>(set-module-dir (pathname-as-directory (concat (getenv "HOME") "/.stumpwm.d/contrib")))
>```

Argh. That looks like tey save it at th ebuild-time…
