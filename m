From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Mon, 18 May 2015 16:21:19 +0000
Message-ID: <6860.c103117823@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-103117823
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the plugin so-files are relatively small in comparison to libasound (<300 kB together vs. ~1.4 MB), so we might consider having the default `alsaLib` attribute contain the plugins needed for pulseaudio playback. Our `libpulseaudio` attribute no longer needs `alsaLib` to build, so we should be able to reverse the dependency and make `alsaLib` depend on `libpulseaudio`.

/cc @wkennington should know more about pulseaudio packaging. Perhaps it's a similar situation in there.
