From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 16:44:31 +0000
Message-ID: <35041.c366289853@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366289853
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running without pulseaudio is the default.

[Pulseaudio is already disabled by default](https://github.com/NixOS/nixpkgs/blob/25ee2516c2f8368eb348630ab3004bb72e2c73f0/nixos/modules/config/pulseaudio.nix#L90), this PR changes nothing in this regard.

> [...] disable libpulseaudio for all the leaf packages, but leave it enabled by default for libraries like libao and ffmpeg. This seems like a okay middle ground suitable for NixOS to me.

This is not acceptable since it causes unnecessary rebuilds, as discussed above.  I think it's best to keep this change in SLNOS.
