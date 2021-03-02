From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Tue, 02 Mar 2021 06:26:39 +0000
Message-ID: <70230.c788650536@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-788650536
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just lost a couple of hours debugging this without a monitor around my RPi 4B.

The fix is still temporarily mounting `/dev/mmcblk0p1` to edit `config.txt`and adding `hdmi_force_hotplug=1` in part of the config that would be loaded (I used the RPi4-specific section).
