From: "veninga" <veninga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode on kernel 5.x garbles the screen after short time working
Date: Tue, 18 Feb 2020 14:41:10 +0000
Message-ID: <80439.c587492701@nixpkgs.nixlore.dev>
In-Reply-To: <80439@nixpkgs.nixlore.dev>
References: <80439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80439#issuecomment-587492701
X-GitHub-Login: veninga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want my binary?
.Xresources
urxvt*scrollBar: false
urxvt*background: Black
urxvt*foreground: White
urxvt*cursorColor: Orchid
urxvt*saveLines: 5000
urxvt*font: xft:Larabiefont Free:antialias=true:pixelsize=15
URxvt.perl-ext-common: default,matcher
URxvt.url-launcher: /run/current-system/sw/bin/xdg-open
URxvt.matcher.button: 1
URxvt.matcher.rend.0: Uline Bold fg5

But I tried with no resources and still the same problem. 
xrdb -remove
urxvt
some seconds work ->same problem

It just tried login from urxvt via ssh to other server. Then I have no problem with the terminal, strange. When I log out I again have te problem on the local machine.

Some info on my machine. It is running on a macbook pro in a vmware-fusion vm.
