From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Sun, 22 Nov 2015 22:58:38 +0000
Message-ID: <11197.c158816615@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158816615
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like I'm "nobody" :-)

anyway, I'm using network manager with nixos on 3 different machines and all work the same way (ModemManager service is "dead" from the start). I did just small grepping in /etc/udev and probably there are some udev rules to activate modem manager only where needed, or udev/systemd integrations which are activating that.

For me those rule are not working as I'm using Huawei E3372 and in nixos there are no udev rules to handle that mdodem. Looks like I had to do "usb_modeswitch" to make modem properly detected. Hence my problems with it.
