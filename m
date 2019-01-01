From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 23:12:58 +0000
Message-ID: <53111.c450764249@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450764249
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I:

1. Removed the local desktop file to get back to a situation with Gnome Weather not showing in the menu.

2. Added glib to the `configuration.nix` and `nixos-rebuild switch`.

3. Restarted the computer, just to be sure.

Gnome Weather is not showing. But gapplication seems to be installed.

~~~
find / -name gapplication

find: ‘/run/user/1000/gvfs’: Permission denied
/nix/store/wsc3l9m3s0n4hpby4d69frqi7zyi5fnm-system-path/share/bash-completion/completions/gapplication
/nix/store/zb1m0cjd8d9m7c76q2zr8nrnzi6him4s-glib-2.56.0/share/bash-completion/completions/gapplication
/nix/store/0g0icfkz98f3hcb5sin35z2ciq1nsfv1-glib-2.56.0-dev/bin/gapplication
/nix/store/rdj63a6h1pvmxzaaz8w179f9pdl7jhva-system-path/share/bash-completion/completions/gapplication
/nix/store/g2jrz7fm4lnwrbhl444bcppls1ccfq7r-system-path/share/bash-completion/completions/gapplication
~~~

But it is not in the path, or at least I do not have the completion in a terminal when I type `gapp<tab>`.
It was probably already installed before I explicitely added glib in `configuration.nix`. I can find it on my other (18.03) computer with no modifications to `configuration.nix`.

I am not sure I understood well what you requested me to do. I would have been very surprised to have Gnome installed without glib.
