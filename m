From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Date: Sun, 24 Jan 2016 13:51:39 +0000
Message-ID: <11970.c174299688@nixpkgs.nixlore.dev>
In-Reply-To: <11970@nixpkgs.nixlore.dev>
References: <11970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11970#issuecomment-174299688
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error here, Sound suddenly stopped working; after some baffled searching and profile switching I found out that my pulse device had been muted somehow. oO
Maybe it happened at the switch.

Ah, and the name of the devices changed! Before it was simply `0`, now it’s `alsa_output.pci-0000_00_1b.0.analog-stereo`

This should work to find out the name:

```
pactl info | sed -n 's/default sink: \(.*\)$/\1/p'
```

and to increase the volume by 2db:

```
pactl set-sink-volume $(pactl info | sed -n 's/default sink: \(.*\)$/\1/p') +2db
```

Maybe should put that in the wiki.
