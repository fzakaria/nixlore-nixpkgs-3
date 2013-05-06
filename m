From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Mon, 06 May 2013 07:17:52 +0000
Message-ID: <490.c17469005@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-17469005
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing a few bugfix updates I committed and they seem fine. Now there's only the issue with **default font configuration**:
- Up to now there was nothing set in environment, so it should behave as freetype defaults (as _without_ infinality). @viric: I suppose this default has changed when updating freetype in x-updates.
- There's a fine-grained control over the appearance of fonts through the environment. Detailed description is in http://www.infinality.net/fedora/linux/zips/freetype-infinality-2.4.11-20130104_04-x86_64.tar.bz2 in file `infinality-settings.sh`. There are also some example combinations that should simulate particular systems (like Win7, Ubuntu, IPad) and also a compromise _default_ profile that _should please most people_ (and there are more aggressive profiles). IMHO it does look better than the freetype's default, but that's quite a personal thing.
- @viric: for lighter appearance you probably want to increase INFINALITY_FT_BRIGHTNESS to something like 80 (it's probably best to take one of the profiles and only update this variable). Or you may want to switch to fonts that were _designed_ lighter (some have light variants, e.g. DejaVu Sans has ExtraLight).
- **I suggest** we take this _default_ environment and add it into the system-wide profile, probably through nixos modules/config/fonts.nix (I haven't yet verified it _can_ be done in this file).

The default font configuration belongs into nixos, so I would **merge** the branch as it is now. I believe almost all build errors relative to trunk are transient. Certainly, `racket` is an exception, but I failed to fix this one http://hydra.nixos.org/job/nixpkgs/xorg-test/racket.x86_64-linux

I'm giving you additional time to react **until wednesday around noon** (European time) before I merge to master. IMHO we've discussed all this for a long enough time (except for font configuration, but that's a nixos issue, not nixpkgs).
