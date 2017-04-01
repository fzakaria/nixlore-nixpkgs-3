From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: subdirs.el isn't being loaded properly from load-path
Date: Sat, 01 Apr 2017 21:57:03 +0000
Message-ID: <18146.c290949772@nixpkgs.nixlore.dev>
In-Reply-To: <18146@nixpkgs.nixlore.dev>
References: <18146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18146#issuecomment-290949772
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still seems to occur on unstable.

@DamienCassou, your example works because `notmuch` helpfully places all of its files directly in `/nix/store/xxx-emacs-packages-deps/share/emacs/site-lisp`.

`mu` places its files in `/nix/store/xxx-emacs-packages-deps/share/emacs/site-lisp/mu4e`, which doesn't get added to `load-path`.

I'm not launching emacs with `-Q`, and `(package-initialize)` is the first line in my `.emacs`.
