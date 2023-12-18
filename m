From: "Al-Ghoul" <Al-Ghoul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight doesn't work
Date: Mon, 18 Dec 2023 08:24:39 +0000
Message-ID: <59421.c1859760608@nixpkgs.nixlore.dev>
In-Reply-To: <59421@nixpkgs.nixlore.dev>
References: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421#issuecomment-1859760608
X-GitHub-Login: Al-Ghoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I've the same issue (My keyboard isn't supported) I usually turn my keyboard's backlight with Scroll Lock (on windows);
I've had the same issue earlier with Archlinux and they had the following solution in their docs/wiki and that works on NixOS for me 
```bash
echo 1 > /sys/class/leds/tpacpi::kbd_backlight/brightness # For me I replaced tpacpi::kbd_backlight with input3::scrolllock
```
However you'll need sudo or root user for this.
Reference: https://wiki.archlinux.org/title/keyboard_backlight
