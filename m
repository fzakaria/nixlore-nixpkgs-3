From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Tue, 14 Jan 2020 09:27:36 +0000
Message-ID: <71283.c574083024@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-574083024
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm not using Musnix, should I still set the PCI ID and the irq names?

No, those are musnix settings.

>So if I do end up needing an RT kernel, should I first switch from nixos-19.09 to nixos-unstable, and from nixpkgs to nixpkgs-unstable?

No, if anything, the other way around. I think the kernels are actually only broken for unstable.
Also: the nixos version is what determines the version of everything you configure in configuration.nix, and the nixpkgs version is for everything you install ad-hoc, via nix-env.
So no need to change both.

>I thought Nix was in general very conservative about maintaining intermediate work until instructed to collect garbage explicitly.

Nix keeps all finished store paths until garbage collected.  There's no point in keeping unfinished and/or broken paths, so it doesn't.

>  Latency in that context does matter to me.

Fair enough. Still: give it a go without a complicated setup first.
Read up on jack and how to set it's latency.

You didn't reply on the main point though: did you get jack running?
