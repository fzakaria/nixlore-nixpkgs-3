From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome 3.32.1 staging updates
Date: Mon, 22 Apr 2019 23:48:26 +0000
Message-ID: <60056.c485591088@nixpkgs.nixlore.dev>
In-Reply-To: <60056@nixpkgs.nixlore.dev>
References: <60056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60056#issuecomment-485591088
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's a dependency of `mesa-noglu` (probably `pythonPackages.Mako`, though the log isn't all that clear) that fails which then propagates to libsoup through gobject-introspection. `mesa-noglu` doesn't itself depend on glib so should be unrelated.

I based the commits on staging and master's merge base so could easily switch to master to check the builds there if that's wanted.
