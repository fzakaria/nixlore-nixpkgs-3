From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Sun, 23 Sep 2018 14:07:24 +0000
Message-ID: <46396.c423819143@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396#issuecomment-423819143
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping. I still think this need to be merged.

Let me remind you that this also fixes

> - Normally I `exec xmonad` at the end of `.xsession`. With `lightdm` exiting `xmonad` brings the system into an unusable state, `lightdm` just keeps running, showing its background window as if nothing happened, and you have to login in another tty and restart `display-manager` manually to get anything done.

mentioned in https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-419670755

Also of note since the switch to `lightdm` are the following discourse topics
https://discourse.nixos.org/t/stuck-with-a-failing-lightdm/930/1 and
https://discourse.nixos.org/t/how-to-upgrade-from-18-03-to-18-09/933/1

Both have "`lightdm` doesn't works until you rebuild and reboot your system several times" symptoms, no idea why or what, but looks interesting.
