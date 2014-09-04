From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA sound mixing broken
Date: Thu, 04 Sep 2014 21:34:08 +0000
Message-ID: <3971.c54548724@nixpkgs.nixlore.dev>
In-Reply-To: <3971@nixpkgs.nixlore.dev>
References: <3971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3971#issuecomment-54548724
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled pulseaudio but I see some stuff pulls it in anyway.

I have resolved the problem by a series of events which involved reboots. In the end I was able to arrive at the same system config as the ‘broken’ one but with working sound so it seems to me that maybe it was a kernel change or something. I will close the issue unless you want to pursue it at which point feel free to reopen and ask away.

Edit: I should say that the events were basically rollback -> reboot -> pick older config -> confirm sound works -> nixos-rebuild -> boot into newest config. I suspect a reboot would have worked without anything extra.
