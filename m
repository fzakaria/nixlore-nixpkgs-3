From: "gyroninja" <gyroninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emoji Fonts Crash st
Date: Sun, 22 Sep 2019 20:40:58 +0000
Message-ID: <69073.c533916782@nixpkgs.nixlore.dev>
In-Reply-To: <69073@nixpkgs.nixlore.dev>
References: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073#issuecomment-533916782
X-GitHub-Login: gyroninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar The problem is that the black and white version is not a true fallback font. The color version of the font supports more emoji characters.

As simple proof of why the emoji from the OP fails.

```
hb-shape NotoEmoji-Regular.ttf $(echo -e "\U1F923")
[.notdef=0+2600]
```

```
hb-shape NotoColorEmoji.ttf $(echo -e "\U1F923")
[gid1076=0+2550]
```

Obviously, since the color version is the only font that offers the character it will be the one that is used. Ideally we should have parity between the black and white and color fonts (or at least the color ones being a subset of the black and white ones). If this was the case then this issue would not pop up.  I'm not that knowledgeable about the about the current emoji fonts out there as I do not personally have a need for them so I'm not sure if there exists a font where this is true. There's always the option of manually chopping off the extra color fonts that don't have a fallback, but that is extra work. Or the reverse where you put dummy symbols in the black and white font so that it at least falls back to something and does not crash an application using libXft.
