From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 19:21:42 +0000
Message-ID: <9110.c127727483@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127727483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User config: personally, I would expect that if I put some files into the user config instead of the system one, it will create the _same_ result for that user. But that's probably just nitpicking ATM.

Another minor twist that got introduced: controlling the default font for a family by a file `conf.d/30-familyName.conf` installed with the fonts. #6793 That allows choosing among them also by standard nix-env priorities. I think interleaving isn't needed for those and it's enough to process them after the upstream config.
