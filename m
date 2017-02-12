From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd `graphical-session.target` does nothing
Date: Sun, 12 Feb 2017 01:07:49 +0000
Message-ID: <22671.c279188414@nixpkgs.nixlore.dev>
In-Reply-To: <22671@nixpkgs.nixlore.dev>
References: <22671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22671#issuecomment-279188414
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of work has to go into converting the existing DE's to use systemd as opposed to the current session scripts and until that happens, you are not going to get proper support for ```graphical-session.target```.

I have done some work on KDE for this, but it's not ready yet.

One quick workaround is to manually define a target like ```kde-session.target``` and have it depend on ```graphical-session.target``` and structure your dependencies accordingly. You have to have another target depending on graphical-session as it cannot be activated manually.

Then after X has launched, run ```systemctl --user kde-session.target``` in a terminal.
