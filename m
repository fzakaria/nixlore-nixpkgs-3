From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Mon, 30 Oct 2017 08:01:55 +0000
Message-ID: <21439.c340369500@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-340369500
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conflict between `getty@tty1.service` and gdm is OK and needed for boot. The issue comes from nixos activation script restarting all active targets, notably `getty.target` which starts getty@tty1.service and breaks conflicts.
I see three ways to solve this:
- keep gdm on tty1 with conflict on `getty@tty1`
  - and stop activation script restarting `getty.target` with `systemd.targets.getty.unitConfig.RefuseManualStart = "yes";`
  - or fix up the activation script to fully support conflicts
- move gdm to tty7 with no conflicts. This can be done with configure flags `"--with-initial-vt=7"` [like this](https://github.com/deedrah/nixpkgs/commit/d761e66a41e09bb0a1ebe31612f3678f9ba801a1)
