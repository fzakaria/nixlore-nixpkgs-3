From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Mon, 24 Nov 2014 05:23:10 +0000
Message-ID: <5101.c64153353@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-64153353
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More notes:

```
$ uname -a
Linux angel-nixos 3.17.4 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
```

I tried adding the kernel parameter `radeon.dpm=0` as suggested here: https://bbs.archlinux.org/viewtopic.php?id=178307 .  It does not fix the problem, although I don't see the rv770_restrict... messages in dmsg any more.  I haven't tried `nomodeset` yet.

https://www.libreoffice.org/bugzilla/show_bug.cgi?format=multiple&id=69120 mentions the same error message, but not the symptom I have.

I have two monitors connected by DVI.  The left one is rotated.  xorg.conf:

```
# Thanks to http://manual.aptosid.com/en/hw-dev-mon-en.htm accessed 20130129.

Section "Monitor"
    Identifier "Monitor0"
    Option "Rotate" "Left"
    Option "PreferredMode" "1680x1050"
EndSection

Section "Monitor"
    Identifier "Monitor1"
    Option "RightOf" "Monitor0"
    Option "PreferredMode" "1920x1200"
EndSection

Section "Device"
    Identifier "TheDevice"
    Option "Monitor-DVI-0" "Monitor0"
    Option "Monitor-DVI-1" "Monitor1"
EndSection
```
