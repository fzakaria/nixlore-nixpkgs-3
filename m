From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybinder-3.0: Add package
Date: Sun, 13 Jul 2014 17:13:16 +0000
Message-ID: <2417.c48846342@nixpkgs.nixlore.dev>
In-Reply-To: <2417@nixpkgs.nixlore.dev>
References: <2417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2417#issuecomment-48846342
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor The lua binding was removed in https://github.com/engla/keybinder/commit/1194ed26766d186f9e6fbefc7e69c9ba824e989b, with the following commit message:

> Remove lua-keybinder and m4/ax_lua.m4
> lkeybinder.c remains in the examples/ directory. With ax_lua.m4, we
> remove the only remaining piece under GPL (GPLv3+) specifically, leaving
> libkeybinder-3.0 as a pure X11 license user (and public domain examples).

The python binding was removed in https://github.com/engla/keybinder/commit/68a62c7998df5b4909aa68817beb7c044eaeb8af:

> Remove python-keybinder as pygtk will never be compatible with GTK+ 3
> python-keybinder will continue to be supported in the GTK 2 branch
> (releases of libkeybinder0).

I'll see if I can remove python and lua from the buildInputs, as they shouldn't see any use...
