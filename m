From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate weather applet fails to get weather
Date: Thu, 10 Jan 2019 00:54:24 +0000
Message-ID: <53700.c452929415@nixpkgs.nixlore.dev>
In-Reply-To: <53700@nixpkgs.nixlore.dev>
References: <53700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53700#issuecomment-452929415
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `glib-networking` to `libmateweather` would not do anything, since `glib-networking` is loaded from the runtime environment. `wrapGAppsHook` will wrap executables in `bin` and `libexec` directories, setting `GIO_EXTRA_MODULES` variable correctly – that is an operation which does not make sense for libraries, it should work for `mate-applets`, though.
