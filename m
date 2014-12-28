From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 21:49:46 +0000
Message-ID: <5486.c68220715@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68220715
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There, I pushed a possible solution, from previous comment, I removed the `/run/log/journal` entries (do not know why I put them there in the first place), then added a third line, for the logs, otherwise permissions are applied only to folders and not the logs, I also restricted the permissions a bit so that logs do not have executable flags, and also found this: http://lists.freedesktop.org/archives/systemd-devel/2014-April/018720.html
but reading that I am even more confused, in this link there is a possible solution, but it sets setgid and executable flags on everything from `/var/log/journal` downwards (upper case Z means recursive).
