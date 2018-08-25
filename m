From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backtick Glyph (`) overlapping/rendering error in Firefox
Date: Sat, 25 Aug 2018 17:28:19 +0000
Message-ID: <45621.c415984535@nixpkgs.nixlore.dev>
In-Reply-To: <45621@nixpkgs.nixlore.dev>
References: <45621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45621#issuecomment-415984535
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A weird way to check if the issue is with the inputted character, or with the rendering of the character could be to copy this sample backtick: `\`` and paste it in the same situations, where it would combine with a letter.

This strangely looks like a [combining grave accent](https://www.fileformat.info/info/unicode/char/0300/index.htm) `̀` which combines with the character to its left `è` instead of `e\``.

> **NOTE** when saving the post, github *could* realistically replace the combining grave accent with a "real" backtick through unicode normalization. **Only** the first backtick is expected to stay valid after I press save.

EDIT: neat, the semantics of the characters were kept, so the first one is a backtick, the second one is the combining one (which is hard to select).
