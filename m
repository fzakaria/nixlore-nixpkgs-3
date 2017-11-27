From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.xserver: fix defaults of X11
Date: Mon, 27 Nov 2017 05:08:19 +0000
Message-ID: <31268.c347080036@nixpkgs.nixlore.dev>
In-Reply-To: <31268@nixpkgs.nixlore.dev>
References: <31268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31268#issuecomment-347080036
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that if for example you don't want to use a desktop manager at all, you'd need to disable the `xterm` desktop manager, which I think is a bit counter-intuitive. So what we essentially had two variants of "special" DM/WMs prior to this merge, where `""` meant "pick first" and `none` meant pick none at all. The latter is an [actual element](https://github.com/NixOS/nixpkgs/blob/f557844c082fd1b590be3eebec2a3a84acf6973c/nixos/modules/services/x11/desktop-managers/none.nix) of the sessions list.

Now `none` **always** means "pick first" for the reason being, that the `none` session is enabled unconditionally. Apart from that `xterm` is enabled by default which in turn leads to `xterm` being picked as a session because it has more priority than `none`. However in order to specify the real `none` session, you need to explicitly disable *all* of the DM/WMs (by default it's just xterm, but it's still counter-intuitive).

This problem shows up in #32020, because the tests now get `xterm` as DM, despite setting the DM to `none`.

So the solution would be either to change the order of the `none` session to have highest priority (which still is counter-intuitive, because `none` is an actual session in the list) or to revert to the old behavior (which I'd prefer) but improving the type and description for the `default` options a bit to make it more clear what's the difference between `none` and "pick first".
