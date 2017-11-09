From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Thu, 09 Nov 2017 20:12:41 +0000
Message-ID: <31294.c343277342@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-343277342
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this is the likely explanation.

Fontconfig knows from the font metadata that the font is monospaced: for instance Konsole has an explicit toggle to show non-monospaced fonts, but Iosevka Term is listed even when it's off. Since Konsole supports variable width fonts, it may render each glyph with its own width, but XTerm must be trying to calculate the maximum width among all the characters and use it for the width of each one. It's interesting that Emacs (GTK3), despite good variable width support, displays Iosevka Term like Alacritty on the screenshot above; maybe it has different logic for monospace and variable fonts.

> the Iosevka Term now has some glyphs wider than 1sp

You probably meant to say that Iosevka proper has wide glyphs, while Iosevka Term is still fixed width.

For testing, could you generate one version of Iosevka Term that does not share glyphs with non-Term variants, ~~and another version that is exactly like the current release except it is not marked as monospace in the metadata~~? EDIT: The second variant already exists under the name `Iosevka`, Emacs renders it perfectly.
