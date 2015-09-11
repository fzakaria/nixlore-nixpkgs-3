From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Fri, 11 Sep 2015 08:28:37 +0000
Message-ID: <9732.c139484473@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-139484473
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so both VirtualBox 4.3.30 and 5.0.4 give hard lockups on Linux 3.18.21. Reverting to 3.18.16 made to lockups go away (as suggested by https://forums.virtualbox.org/viewtopic.php?f=7&t=68883#p331735, which is probably talking about another issue than the Linux 4.2 lockups).

I'm not seeing the `QT_PLUGIN_PATH` segfaults anymore with 5.0.4.

So it appears that we won't need to revert VirtualBox (since it won't help), but we'll still need a fix for the 3.18 kernel.
