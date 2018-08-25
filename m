From: "ilyaigpetrov" <ilyaigpetrov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Sat, 25 Aug 2018 10:45:26 +0000
Message-ID: <5829.c415960519@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-415960519
X-GitHub-Login: ilyaigpetrov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a workaround:
1) Get graphical iso (nixos-graphical-18.03.133157.fde20125199, e.g.).
2) Boot the default entry from the menu.
3) Get your black screen and give it time to load. The idea is that there is no error, NixOS is loading, you are just blind (thanks @BenKerry ). USB pen drive with R/W-indicator is helpful here.
4) After some time blindly enter command: `systemctl start display-manager` and give it some time again.
5) If you are lucky you will get KDE Plasma shell, otherwise hit enter and try repeating the previous command.
You should be able to install NixOS from this shell, but I'm not sure if it will boot.
