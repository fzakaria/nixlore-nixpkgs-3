From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Thu, 02 Nov 2017 05:01:10 +0000
Message-ID: <29250.c341318221@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-341318221
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure about that? As I recall we need to set up a dmix device for that to happen and I cannot find any config that does that.

@oxij has posted the config [above](https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-328791012) (`cat /nix/store/*-alsa-lib-1.1.4.1/share/alsa/pcm/default.conf`), it appears to setup dmix; and ALSA wiki [says](https://alsa.opensrc.org/Dmix):

> NOTE: For ALSA 1.0.9rc2 and higher you don't need to setup dmix for analogue output. Dmix is enabled by default for soundcards which don't support hardware mixing. You still need to set it up for digital outputs.
