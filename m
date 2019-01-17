From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 11:57:49 +0000
Message-ID: <54083.c455147048@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#issuecomment-455147048
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should've made the motivation clearer.

Run time dependencies should still be handled by wrappers, patching the source, or by automatically hardcoding paths like @jtojnar alluded to (if we could fix this in glib that would be really great).

This PR isn't meant to address those issues.

This is meant to address __optional__ run time dependencies on schemas. Perhaps best exemplified by `dconf-editor` which doesn't require any single schema in particular, but gives the user easy access to modify those it can find. Currently, using `dconf-editor` is a pretty bad experience (it will show random stuff that have snuck in through wrappers, eg. vte terminals). Another example is `gnome-control-center` which builds it's `keyboard` panel using various schemas (from things like `mutter`, but also `gpaste`).

So while we all agree it's pretty poor design to pick up build times dependencies from the global environment. It's actually sometimes used correctly to pick up optional run time dependencies. Solving this at build time isn't really approriate as it will bloat closures and will never be complete.
