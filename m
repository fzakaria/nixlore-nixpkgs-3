From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Tue, 19 May 2020 16:01:02 +0000
Message-ID: <72597.c630916971@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-630916971
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't know how to deal with this breaking change. I have user sesions that can either be initiated via local login (graphical session) or via SSH from remote. Depending on the setting of the pinentry program only one of them will get a proper pinentry prompt.

In a graphical setting a graphical pinentry should be used, in a terminal the ncurses interface.

Before this change (whatever it was, I lost track of the exact PR & commit) users would be prompted via either the graphical interface or ncurses. Just depending on the environment. (e.g. no `DISPLAY` set would most likely fall back to ncurses). None of the current variants support that use case anymore.

Also the entire non-interactive (aka no systemd user session) use-case isn't really looking great anymore.

I believe this change was done to change things to the better but so far I fail to see the big picture. It is a bit of closure size reduction and breaking decade old use-cases.
