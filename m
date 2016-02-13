From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Sat, 13 Feb 2016 18:37:24 +0000
Message-ID: <9247.c183719309@nixpkgs.nixlore.dev>
In-Reply-To: <9247@nixpkgs.nixlore.dev>
References: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247#issuecomment-183719309
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what its worth: I've just had the exact same problem on a machine running openSUSE Tumbleweed. After a system update, Firefox stopped playing audio, apparently because it ignored the ALSA configuration and tried to use the HDMI card. Only after swapping the device order via modprobe did it work again, asoundrc et al had no effect.
