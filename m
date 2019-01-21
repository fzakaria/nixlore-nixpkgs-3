From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE font letter missing problem on linux (not nixos)
Date: Mon, 21 Jan 2019 19:11:26 +0000
Message-ID: <22719.c456173835@nixpkgs.nixlore.dev>
In-Reply-To: <22719@nixpkgs.nixlore.dev>
References: <22719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22719#issuecomment-456173835
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note that this also happens for me with the `igv` package and setting `awt.useSystemAAFontSettings` to either `on` or `off` also fixes the issue.

Tried all the options listed in the [oracle documentation](https://docs.oracle.com/javase/6/docs/technotes/guides/2d/flags.html#aaFonts) with the following results

* `off|false|default`  -- okay (fonts are very pixelated though)
* `on`  -- okay (fonts are nice and smooth)
* `gasp`  -- okay (fonts are nice and smooth)
* `lcd|lcd_hrgb`  -- missing letters
* `lcd_hbgr`  -- missing letters
* `lcd_vrgb` -- missing letters
* `lcd_vbgr` -- missing letters

so it seems to be an issue with LCD based anti-aliasing.
