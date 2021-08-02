From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure Global Cursor Theme - Breeze, Paper, etc...
Date: Mon, 02 Aug 2021 02:28:04 +0000
Message-ID: <22652.c890664750@nixpkgs.nixlore.dev>
In-Reply-To: <22652@nixpkgs.nixlore.dev>
References: <22652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22652#issuecomment-890664750
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if / when I'll ever contribute a proper solution, but using `xsettingsd` and its default behaviour of loading from `/etc/xdg` it *is* possible to make a *correct enough* global configuration for many "X resource" type options, including cursor theme and size. (Assuming xsettingsd is ran through e.g. a systemd-user service in the user session.)

Maybe these hints will help someone write up a module for these things.
