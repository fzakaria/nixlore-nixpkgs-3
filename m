From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Thu, 22 Feb 2018 05:32:38 +0000
Message-ID: <35292.c367572351@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367572351
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we please stop with this religious and condescending discussion style and agree that we have users that want ALSA xor Pulseaudio and try to reach a consensus that works for everyone?

Regarding disabling sound by default: I only brought it up because servers, VMs and containers generally don't need to have sound support. The sound module would add `alsaUtils` to the system closure and an `alsa-store` service which is not needed at all. This has nothing to do with a change to pulseaudio. I probably shouldn't have brought it up here, sorry.

It is my impression that right now we build most software with pulseaudio if it is supported. So why is that the case?

For instance, I do actually have problems with the ALSA pulseaudio plugin if I'm streaming to remote pulseaudio servers over the network. You might say now that pulseaudio is of course broken but that is not helpful for me because the network streaming part of pulseaudio generally works really well for my use case.

Treating libpulseaudio like libGL sounds like interesting idea to explore. Does anyone know the libpulseaudio API well enough to know if we would run into trouble here? Does pressureaudio mock/implement the complete libpulseaudio API and are the ABIs compatible?

Does anyone know if the libpulseaudio API exposes functionality that is needed and can't be implemented or emulated via the ALSA plugin?

The reality is that most NixOS desktop users counting by the votes in all the PRs and issues that are linked here are using Pulseaudio. As a compromise, why not go a similar route here as with the proposed solution to `sound.enable` by keeping the current `hardware.pulseaudio.enable` default (false) and add a line to the configuration.nix by `nixos-generate-config` to make new users more aware of what options are available?
