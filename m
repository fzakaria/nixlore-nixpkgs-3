From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Sun, 22 Oct 2017 20:10:07 +0000
Message-ID: <21439.c338505364@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-338505364
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I haven't experienced any trouble like this lately. (So if it wasn't for others here, I'd close the issue.) (UPDATE: I was wrong, "nixos-rebuild switch" restarts the desktop on NixOS 17.09 when using GNOME.)

But just to rule out statefulness in $HOME, try adding a "test" user to your system and use that for a bit.

I'm saying this because I just had trouble with screen locking not working in GNOME. When pressing Super+L I only got ```.gnome-shell-wr[1237]: Screen lock is locked down, not locking``` in the system log. This happened since updating to NixOS 17.09 and/or toggling ```services.xserver.displayManager.gdm.autoLogin.enable```. Using a new user worked, but the real fix was found here https://bbs.archlinux.org/viewtopic.php?pid=1718174#p1718174. (How did messing with NixOS upgrade and/or ...gdm.autoLogin end up changing a dconf setting?!)
