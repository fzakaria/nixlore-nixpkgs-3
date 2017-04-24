From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Mon, 24 Apr 2017 17:10:01 +0000
Message-ID: <5071.c296749449@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-296749449
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those that are wondering how to actually run gnome-shell in wayland you should be able  to run it from a tty like this (kill gnome-shell before you want to switch to another tty though, or else things might hang):
```
export XCURSOR_PATH="~/.icons:/run/current-system/sw/share/icons"
gnome-shell --wayland
```

The cursor path is set in the gnome desktop-environement module, so I'm not sure if it's easy to include it in the gnome-shell wrapper, though it would be nice.
