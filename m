From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex can't utilize hardware acceleration
Date: Tue, 16 Jul 2019 07:27:26 +0000
Message-ID: <64098.c511699779@nixpkgs.nixlore.dev>
In-Reply-To: <64098@nixpkgs.nixlore.dev>
References: <64098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64098#issuecomment-511699779
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunately quite easy to confuse graphics acceleration with video (decoding/encoding) acceleration…

Video acceleration is enabled by the VDPAU API, which is configured on NixOS using the [hardware.opengl.extraPackages](https://nixos.org/nixos/manual/options.html#opt-hardware.opengl.extraPackages) (bit of a misnomer) option. Try setting yours to the example provided and see if that helps.
