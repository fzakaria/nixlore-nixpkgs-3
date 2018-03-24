From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Sat, 24 Mar 2018 16:04:45 +0000
Message-ID: <37703.c375902732@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-375902732
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unaware of "JAVA_HOME". Definitely for that one.

As for `SAL_USE_VCLPLUGIN`. That may indicate a bug in glib that effects other applications and should be patched in glib.  Pulling back up the history of why I did that:

* https://bugs.archlinux.org/task/57036
* notes the issue started with a recent glib release
* https://bugzilla.gnome.org/show_bug.cgi?id=761102#c53
* long discussion. big mess.
* arch and fedora appear to be releasing patched glibs?
* not resolved in upstream glib?

Not sure what glib is TBH. Is that "gnulib" in nixpkgs?
