From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caps lock indicator light does not work during stage 1 boot
Date: Wed, 14 Sep 2016 04:35:41 +0000
Message-ID: <12456.c246904237@nixpkgs.nixlore.dev>
In-Reply-To: <12456@nixpkgs.nixlore.dev>
References: <12456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12456#issuecomment-246904237
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue still exists in unstable as of ... whenever I last updated it, which was no more than two or three weeks ago. (The reboot I tested it with wasn't a planned one or I'd have updated first. :))

I have now added the following to my config, and will report back after my next reboot as to whether it worked. This should be in a week or two.

```
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="leds", ENV{DEVPATH}=="*/input*::capslock", ATTR{trigger}="kbd-ctrlllock"
  '';
```
