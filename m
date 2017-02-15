From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCF fonts no longer selectable via lxappearance or via termite config
Date: Wed, 15 Feb 2017 20:18:11 +0000
Message-ID: <22607.c280126441@nixpkgs.nixlore.dev>
In-Reply-To: <22607@nixpkgs.nixlore.dev>
References: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607#issuecomment-280126441
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I changed the title after figuring out a few things. To start with, I solved the issue on Arch. I thought it was the same issue (and I still think it's _very_ similar!) but it is not yet solved on NixOS. Basically, PCF fonts now use longer 'family names', so 'tewi' became 'lucy tewi', at least on Arch. This was an upstream change with freetype2, I think. As for the fonts showing up all weird looking, I was basically selecting a font that it couldn't find, and so it was falling back to DejaVu Sans. This can be checked by running `fc-match tewi` or whatever font, and seeing that it comes up with DejaVu Sans instead of the right font. I guess fixed width fonts just don't show up well in most terminals. On Arch I was able to find the new font names with `fc-list | grep -i tewi' and so on. On NixOS this is not showing _any_ results. These distros are of course, very different, so perhaps someone can help me here. I've got both tewi and terminus installed declaratively via configuration.nix. I cannot verify they are properly installed, except that every other package I have listed there seems to be working.

If you need any more info from me, just ask!
