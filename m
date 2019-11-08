From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Fri, 08 Nov 2019 22:37:36 +0000
Message-ID: <73077.c552017703@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552017703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never encountered this problem in GNOME. Strace also prints that it uses `xdg-open`. I tried changing the default web browser to Epiphany but it launched there correctly as well.

The `LD_PRELOAD` is suspicious. It appears that xdg-open [just](https://gitlab.freedesktop.org/xdg/xdg-utils/blob/0547886c0a7ae79145998495a6e3af6a1450d0c7/scripts/xdg-open.in#L131) calls kde-open on KDE, no idea how that works internally. But libredirect caused some issues in the past so maybe it is somehow interacting.

Could you obtain output of running `env LD_PRELOAD=… strace -f xdg-open "https://nixos.org"`?
