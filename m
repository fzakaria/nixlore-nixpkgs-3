From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Mon, 17 Aug 2015 19:24:28 +0000
Message-ID: <9247.c131936075@nixpkgs.nixlore.dev>
In-Reply-To: <9247@nixpkgs.nixlore.dev>
References: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247#issuecomment-131936075
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `gstreamer` version does not seem to respect `/etc/asound.conf`. My laptop has two sound cards -- HDMI and PCH: 

```
$ aplay -l
**** List of PLAYBACK Hardware Devices ****
card 0: HDMI [HDA Intel HDMI], device 3: HDMI 0 [HDMI 0]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: HDMI [HDA Intel HDMI], device 7: HDMI 1 [HDMI 1]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: HDMI [HDA Intel HDMI], device 8: HDMI 2 [HDMI 2]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 1: PCH [HDA Intel PCH], device 0: ALC3226 Analog [ALC3226 Analog]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
```

Now, the sound card used by default is card 0 (HMDI) -- which is no good for me, because the laptop's speaker works only with PCH. So I switched the default device to card 1 by having `configuration.nix` create an `/etc/asound.conf` file that says:

```
sound.extraConfig = ''
  pcm.!default {
          type hw
          card PCH
  }

  ctl.!default {
          type hw
          card PCH
  }
'';
```

This worked fine, until @wkennington updated to `gstreamer-1.0`, which does not respect that setting for some reason. I managed to work around that issue by replacing the `/etc/asound.conf` bit with a slightly more hard-core approach:

```
boot.extraModprobeConfig = "options snd_hda_intel index=1";
```

This config option makes sure that PCH becomes card 0 -- the default -- and Firefox works fine ever since.
