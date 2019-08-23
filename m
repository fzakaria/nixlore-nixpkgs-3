From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: wrap at-spi-bus-launcher
Date: Fri, 23 Aug 2019 03:26:03 +0000
Message-ID: <67320.c524158181@nixpkgs.nixlore.dev>
In-Reply-To: <67320@nixpkgs.nixlore.dev>
References: <67320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67320#issuecomment-524158181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, yeah `gtk3` has no business being there. It is much more nuanced with `dconf.lib`. Since some GSettings backend is required for almost everything (including GTK) but we cannot specify dependencies on abstract interfaces (matched by ABI/D-Bus interface/icon names…) instead of concrete packages and there was only one practical backend on Linux, we are adding it everywhere. Icons are in similar situation but there are countless alternatives so I prefer for them to be chosen by user.

There was some love given to the keyfile backend recently so perhaps we could drop the dconf backend by default and only set it in GNOME module.

I am more and more sceptical with regards to `wrapGAppsHook`. I agree that it is convenient but it will gladly wrap all binaries with everything in inputs, even things only needed for tests. I would like to experiment with some more targetted methods like the AST modifications/Coccinelle.
