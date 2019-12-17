From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 17 Dec 2019 08:42:49 +0000
Message-ID: <53843.c566441799@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-566441799
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this with my `xmonad + lightdm autologin` setup. Works perfectly. I was a bit surprised to get an xterm window though, when not explicitly setting `defaultSession` to "none+xmonad"
(it chose "xterm+xmonad" otherwise) even though I set `services.xserver.desktopManager.xterm.enable` to false. I guess xterm somehow always winds up in the sessions?
