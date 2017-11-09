From: "be5invis" <be5invis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Thu, 09 Nov 2017 18:54:50 +0000
Message-ID: <31294.c343254602@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-343254602
X-GitHub-Login: be5invis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkocha2 The TTC is a compressed Font format, that one file can provide multiple sub-fonts with glyph shared. I suspect that the glyph sharing may cause Linux think the Font being non-monospace, since the Iosevka Term now has some glyphs wider than 1sp, which comes from other sub-fonts in the TTC.
