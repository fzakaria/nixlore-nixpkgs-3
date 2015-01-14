From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asound.conf configurability (problem with sound on Dell XPS 13)
Date: Wed, 14 Jan 2015 00:15:55 +0000
Message-ID: <5755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5755
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just recently installed nixos. And I'm new to it. I had a few problems installing nixos on my new laptop Dell XPS 13.

One problem was that I had no sound by default. The problem it that alsa detect 2 sound cards on my laptop: "hw:1,0" -- the real one and "hw:0,0" -- I don't know what it is. Presumable it is HDMI sound, but I'm not sure.

By default, when no /etc/asound.conf present, alsa uses hw:0,0. So I wrote asound.conf to select hw:1,0 as a default sound card.

```
pcm.!default {
    type plug
    slave.pcm "hw:1,0"
}

ctl.!default {
    type hw
    card 1
}
```

The second problem was the was no mixing enabled. I had to enable mixing manually:

```
pcm.!default {
   type plug
   slave.pcm {
      type dmix
      ipc_key 1024
      slave.pcm "hw:1,0"
   }
}

ctl.!default {
    type hw
    card 1
}
```

I think that is it very useful to allow configuring alsa in configuration.nix.

As a user I would like to have:
- simple option to select the default card/device
- simple bool flag to enable dmix. By default this flag should be true as user expects to be able to play sound from many programs simultaneously. Probably when pulseaudio is enabled this flag should default to false, as pulseaudio could do mixing instead of dmix.
- (for advanced users) ability override settings and write asound.conf directly.

Also I think hardware-configuration.nix should detect Dell XPS 13 and set default sound device to "hw:1,0". Probably even better solution would be if alsa automatically select right sound card as "card 0". But I don't know where to report this bug to.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5755
