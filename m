From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable iwd support in networkmanager build
Date: Sun, 02 Sep 2018 09:31:01 +0000
Message-ID: <45762.c417916959@nixpkgs.nixlore.dev>
In-Reply-To: <45762@nixpkgs.nixlore.dev>
References: <45762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45762#issuecomment-417916959
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I compiled with iwd, and it indeed increases the closure size by ~60MB. I guess its an issue.

By the way, for some reason I also had to manually set
`systemd.services.iwd.wantedBy = [ "multi-user.target" ]`
in my config. Otherwise the iwd service would not start on boot.
I don't quite understand why that is necessary, since the iwd.service file
does specify multi-user.target. Still somehow it was not linked in multi-user.target.wants until I added that to my config...
