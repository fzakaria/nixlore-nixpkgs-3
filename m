From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: add mpris support on linux
Date: Thu, 07 Mar 2019 20:30:08 +0000
Message-ID: <57004.c470682016@nixpkgs.nixlore.dev>
In-Reply-To: <57004@nixpkgs.nixlore.dev>
References: <57004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57004#issuecomment-470682016
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to make optional as systemd is a hard dependency on Linux.

IMHO "optional dependency" means "can be built without it and the binary will still work" which means that since both questions "can it be built without it? will it still work?" have positive answers on Linux this dependency must be made optional even on Linux. In other words, Linux kernel does not imply systemd init daemon (e.g. I run Linux without anything systemd-related on my system) hence it must be made optional.

Given the current attitude towards systemd by nixpkgs I'm not against setting it to `isLinux` by default, though.

> Looks like systemd from the Makefile: https://github.com/cmus/cmus/blob/967a470b31ed2e6fc737ae523ba24b4dfdf81595/Makefile#L24

I see, MPRIS is just a `dbus` interface so depending on the whole of `systemd` for that seems strange to me, but I assume upstream knows better, okay. (But if I cared about that feature I would have checked if it could be built with `dbus` libs only too. `dbus` does not imply `systemd` either.)
