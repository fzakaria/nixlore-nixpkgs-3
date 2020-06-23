From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Tue, 23 Jun 2020 12:58:00 +0000
Message-ID: <78090.c648128270@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-648128270
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Raspberry Pi 4 Model B is an aarch64 device, but since you said "(armv7l)" I am assuming this comes from raspios (née Raspbian) which is running on 32 bit.

Ah, I was super confused by that. So `uname` shows `armv7l ` if it’s running on a 32bit system, which raspios is, but the system itself is 64 bit.

I think I’m gonna try again with the `/var/empty` fix, I only used the PR that was merged into master last week.

> I don't know that you can successfully infect a 32 bit ARM system with an aarch64 NixOS system.

I wonder, nixos-infect should not require running any 64bit executables before reboot, and after reboot it has a 64bit kernel … though the question is whether the boot partition stuff is set up correctly by nixos-infect anyway, and if it’s not I would be in the same situation as with the SD image.

Thank you for the help!
