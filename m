From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate weather applet fails to get weather
Date: Sun, 12 May 2024 14:52:51 +0000
Message-ID: <53700.c2106272636@nixpkgs.nixlore.dev>
In-Reply-To: <53700@nixpkgs.nixlore.dev>
References: <53700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53700#issuecomment-2106272636
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 ugly workarounds are done right now:

- #262496 propagated `glib-networking`
- #311074 enabled `services.gnome.glib-networking`

So I assume this is already fixed in 23.11. Note that since https://github.com/NixOS/nixpkgs/pull/289062 the weather applet is built in-process since we want to package the wayland session.
