From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Mon, 25 Jul 2022 10:11:18 +0000
Message-ID: <32556.c1193849207@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-1193849207
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works flawlessly, displays the logo, without any text on boot/shutdown

That "flawlessly" is somewhat arguable, the point of plymouth in my mind has always been that you *can* get logs by pressing escape, in case you need them, so disabling all logging seems a bit counter that :)

Using [boot.initrd.systemd.enable](https://search.nixos.org/options?channel=22.05&show=boot.initrd.systemd.enable&from=0&size=50&sort=relevance&type=packages&query=boot.initrd.systemd) is probably the way forward,  but from my experimentation this still shows the stage1 logs (and a line stating something along the lines of "starting plymouth"), followed by some console flickering when switching to lightdm.
