From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 20 Dec 2019 01:58:15 +0000
Message-ID: <54150.c567754657@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-567754657
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep in mind list-valued configuration: Dconf does not support merging list-valued keys.  At least two important Gnome settings are list-valued: `/org/gnome/shell/enabled-extensions` and `/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings`.  For example, to enable two extensions `a@a` and `b@b`, this must be set to `['a@a','b@b']`.  It is quite hard for `a@a` and `b@b` to be added by different modules & end up with `['a@a','b@b']` at the end if dconf values are nix strings, but very easy if dconf values can be nix lists.
