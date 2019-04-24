From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight doesn't work
Date: Wed, 24 Apr 2019 19:34:27 +0000
Message-ID: <59421.c486394739@nixpkgs.nixlore.dev>
In-Reply-To: <59421@nixpkgs.nixlore.dev>
References: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421#issuecomment-486394739
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to have been some changes that affect brightness. I additionally had issues with the screen brightness on my laptop, however I also got control of the keyboard backlight working as well: 

What I did was followed the instructions from https://github.com/NixOS/nixpkgs/issues/59927#issuecomment-485141310 except for the keyboard brightness you should add your user to the `input` group. 

Then do `xbacklight -list` and you should see a device for your keyboard, for me it was`tpacpi::kbd_backlight`, then you can use `xbacklight` as normal just include `-c $device` ex: `xbacklight -c tpacpi::kbd_backlight -set 50`
