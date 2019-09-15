From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to gnome-3.34
Date: Sun, 15 Sep 2019 08:40:10 +0000
Message-ID: <68318.c531546645@nixpkgs.nixlore.dev>
In-Reply-To: <68318@nixpkgs.nixlore.dev>
References: <68318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68318#issuecomment-531546645
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe because of https://gitlab.gnome.org/GNOME/mutter/merge_requests/460 we need to get a security wrapper on gnome-shell in services.gnome3.core-shell and patch all the paths in the package for it.

Making `${gnome-shell}/bin/gnome-shell` execute a security wrapper which points to `.gnome-shell-wrapped` works.

However, this breaks running other gnome-shell versions as nested sessions (which is useful when developing extensions). This can be solved by only running the security wrapper when executing a session (ie. through the dbus or systemd service). So we should probably make custom wrapper which runs gnome-shell with cap_sys_nice that only services launches.
