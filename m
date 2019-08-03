From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.96.181 -> 1.1.10.546
Date: Sat, 03 Aug 2019 09:37:01 +0000
Message-ID: <65602.c517910888@nixpkgs.nixlore.dev>
In-Reply-To: <65602@nixpkgs.nixlore.dev>
References: <65602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517910888
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, just dropping alsa support entirely would be a bit of a cop out in that case. On the other hand, I don't feel like supporting it when upstream apparently doesn't care for it.

Let's do the revert first to take the urgency out of it: https://github.com/NixOS/nixpkgs/pull/65833

I did some debugging. Apparently `plug:dmix` plays on `hw:0,0` by default. I use my HDMI output though, which is `hw:1,3`.

If I set the output device to `plug:'dmix:CARD=1,DEV=3'` I can get it to work. But that differs per user of course. You can probably change the default alsa device somehow, but that would mean that pulseaudio users (which are probably the majority of users) would have to configure alsa to get spotify to work.

Any ideas how we can have the cake and eat it too? Maybe detect an available pulseaudio daemon at runtime and only use apluse if it can't be found (would be nice if apluse had a mode to do that automatically). But then I'm still not sure if `plug:dmix` would work for every alsa user, I just don't know enough about alsa/pulseaudio.
