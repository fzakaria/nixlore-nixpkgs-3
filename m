From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade bumblebee
Date: Sat, 08 Feb 2014 10:24:36 +0000
Message-ID: <1661.c34540437@nixpkgs.nixlore.dev>
In-Reply-To: <1661@nixpkgs.nixlore.dev>
References: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661#issuecomment-34540437
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor hardware.nvidiaOptimus.disable looks like a lighter version of this - bumblebee will disable the card too (and by similar means - the bbswitch module), but also allows enabling it on demand.

The only situation where I can see nvidia-optimus.nix still being useful is when someone doesn't want to install the proprietary nvidia drivers.
I hope to make that optional, but that's probably a topic for another pull request (I want optirun to be installable without depending on kernel, as I'm hacking on a fakechroot for games).

I propose keeping nvidia-optimus.nix for now, and removing it when bumblebee module won't depend on non-free software.

@PkmX yes, thank you, I think we should follow upstream on this.
I changed the service to restart on crash and only start with display-manager.service (we don't seem to use graphical.target).
