From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Tue, 14 Jan 2020 02:26:52 +0000
Message-ID: <71283.c573969337@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-573969337
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon, per your suggestion, I'm responding here to [everything](https://github.com/musnix/musnix/issues/103) [you](https://github.com/magnetophon/nixosConfig/issues/2#issuecomment-573755952) [wrote](https://github.com/magnetophon/nixosConfig/issues/3#issuecomment-573753078) to me in other issues.

I did not realize latency and stability are all Musnix is for! I thought it configured stuff like JACK, ALSA, and pulseaudio for you.

If I'm not using Musnix, should I still set the PCI ID and the irq names? If so, how?

> At the moment the musnix rt kernel is broken, and I managed to fix it in a hacky way, that only works for one kernel at a time. I chose to "fix" the one that unstable non-rt is using.

So if I do end up needing an RT kernel, should I first switch from `nixos-19.09` to `nixos-unstable`, and from `nixpkgs` to `nixpkgs-unstable`? (That's how I'm interpreting the [Wiki page on channels](https://nixos.wiki/wiki/Nix_channels).)

I've tried building the 4.19 rt kernel a couple times using Musnix, and sure enough, after about an hour it breaks. I was surprised that it has to repeat all the full hour of work each time -- I thought Nix was in general very conservative about maintaining intermediate work until instructed to collect garbage explicitly.

I wrote [a synth](https://github.com/JeffreyBenjaminBrown/monome) in Haskell designed to be triggered by a [monome grid controller](https://monome.org/) in realtime. Latency in that context does matter to me. (My other main music coding project, [a fork of Tidal](https://github.com/JeffreyBenjaminBrown/Tidal/tree/epic/) with a more flexible representation of time and events, doesn't require low latency, just good timing.)
