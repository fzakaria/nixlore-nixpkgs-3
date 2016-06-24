From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-config-printer: update hash to really upgrade to 1.5.7
Date: Fri, 24 Jun 2016 21:07:34 +0000
Message-ID: <16483.c228462323@nixpkgs.nixlore.dev>
In-Reply-To: <16483@nixpkgs.nixlore.dev>
References: <16483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16483#issuecomment-228462323
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that upstream has dropped the "notify" dependency and uses gobject on libnotify instead. I updated the commit.

Last potential ugliness, this is printed:

```
(system-config-printer.py:3064): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
```
