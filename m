From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x-updates status
Date: Fri, 18 Jul 2014 10:10:36 +0000
Message-ID: <3147.c49415569@nixpkgs.nixlore.dev>
In-Reply-To: <3147@nixpkgs.nixlore.dev>
References: <3147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3147#issuecomment-49415569
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's almost ready to merge. Remaining regressions:
- pdf2htmlex doesn't compile with poppler-0.26, even if updated to latest 0.11. CC: @iElectric. This looks like low priority to me.
- thunderbird doesn't compile with freetype-2.5. It's very old version anyway (17.*), so I'll try (again) to update it, or let it use bundled freetype if I fail.

Well, the above was status before merging the haskell update which caused >1.3k new failures here, mostly on darwin (still building ATM). Example: http://hydra.nixos.org/build/12601294/nixlog/1/raw CC @peti.
