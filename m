From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libdrm and mesa to fix https://github.com/NixOS/nixpkgs/issues/163
Date: Thu, 25 Oct 2012 12:17:11 +0000
Message-ID: <171.c9775269@nixpkgs.nixlore.dev>
In-Reply-To: <171@nixpkgs.nixlore.dev>
References: <171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171#issuecomment-9775269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I believe it's best to revert xf86-video-ati to the working version **in trunk** and apply this in the new x-updates.

The llvm dependency is really big. Perhaps only part is needed, otherwise the closures really grow a lot. And it seems real, some more text was on phoronix http://www.phoronix.com/scan.php?page=news_item&px=OTkwOQ

Perhaps we could split it and only add llvm if it's needed (only the Gallium3D drivers AFAIK), but that's for the future updates... I don't believe llvm will become soon a hard dependency for any X apps in mainstream distros.
