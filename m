From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disabling pulseaudio headphone mic boost
Date: Tue, 21 Mar 2017 22:41:58 +0000
Message-ID: <24184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24184
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2016 Dell XPS 13 has a well-known issue in Linux that causes a crackling sound over the headphone jack.

As a workaround I've been running

```bash
amixer -c 0 cset 'numid=10' 1
```

although that needs to be re-run on every reboot.

The [pulseaudio mailing list](https://lists.freedesktop.org/archives/pulseaudio-discuss/2016-January/025271.html) has another suggestion: 

> you can remove the [Element Headphone Mic Boost] sections from these two files:
>
> /usr/share/pulseaudio/alsa-mixer/paths/analog-input-internal-mic.conf
> /usr/share/pulseuadio/alsa-mixer/paths/analog-input-headphone-mic.conf
>
> After that PulseAudio won't touch the boost volume any more.

Can either of the workarounds be accomplished in a NixOS config at present?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24184
