From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Fri, 20 Oct 2017 07:57:03 +0000
Message-ID: <30493.c338134718@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-338134718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Perhaps something is wrong with your setup. If not using your patch:
> If I enable it and remove everything I have that is XMonad and XServer related, I land on a plain tty1 prompt upon reboot.
I log in, I say sway and it complains about X not running.

If you disable xserver, then your should add `hardware.opengl.enable = true;` to your config. But actually you don't need to disable xserver and xmonad to test sway. Just switch to console tty, login and run sway command.
