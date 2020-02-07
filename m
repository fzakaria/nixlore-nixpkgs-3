From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Fri, 07 Feb 2020 13:04:59 +0000
Message-ID: <78346.c583380863@nixpkgs.nixlore.dev>
In-Reply-To: <78346@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#issuecomment-583380863
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine do you still see the behaviour described in https://github.com/NixOS/nixpkgs/pull/25101 (SDDM login screen as background) or is there a different issue now?

Regarding the fix: Yes, running `xsetroot -solid black` should be the best solution IMO (`man i3` seems to suggest setting this in `~/.xsession` - therefore setting it in `extraSessionCommands` should be fine as well (and as `exec` in the i3 config file it should of course also be fine)).
