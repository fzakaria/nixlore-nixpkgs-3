From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.9.1 -> 1.10
Date: Mon, 13 Jul 2015 14:23:52 +0000
Message-ID: <8611.c120946413@nixpkgs.nixlore.dev>
In-Reply-To: <8611@nixpkgs.nixlore.dev>
References: <8611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8611#issuecomment-120946413
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx Hmm, I don't like that random guess, because this packages is not that old.
Also, are you sure, that `redshift-gtk` works? I've pulled and built
`nix-bulid default.nix -A redshift` from you PR alone, got
`/nix/store/9bgn5ggk66arsai6mdimf4c82sh27b00-redshift-1.10`
and running
`/nix/store/9bgn5ggk66arsai6mdimf4c82sh27b00-redshift-1.10/bin/redshift-gtk`
gives
```
ERROR:root:Could not find any typelib for Gtk
Traceback (most recent call last):
  File "/nix/store/9bgn5ggk66arsai6mdimf4c82sh27b00-redshift-1.10/bin/.redshift-gtk-wrapped", line 26, in <module>
    from redshift_gtk.statusicon import run
  File "/nix/store/9bgn5ggk66arsai6mdimf4c82sh27b00-redshift-1.10/lib/python3.4/site-packages/redshift_gtk/statusicon.py", line 32, in <module>
    from gi.repository import Gtk, GLib, GObject
ImportError: cannot import name 'Gtk'
```
