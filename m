From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome 3.22
Date: Thu, 22 Sep 2016 21:58:40 +0000
Message-ID: <17982.c249040499@nixpkgs.nixlore.dev>
In-Reply-To: <17982@nixpkgs.nixlore.dev>
References: <17982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17982#issuecomment-249040499
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland isn't an option at login right now. The first thing to do would be to add it and make it the default (but keep the option to use X.Org, like Fedora does).

Also, I believe `services.xserver.desktopManager.gnome3.enable` should follow [the upstream modulesets](https://blogs.gnome.org/mcatanzaro/2016/09/21/gnome-3-22-core-apps/); which means either creating a new package set and making it the default for `environment.gnome3.packageSet`, or changing `pkgs.gnome3` (the current default package set).

These two things don't need to be done at the same time as upgrading GNOME 3.22 if that would delay it.
