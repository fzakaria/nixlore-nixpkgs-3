From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 14:10:51 +0000
Message-ID: <46769.c422032457@nixpkgs.nixlore.dev>
In-Reply-To: <46769@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#issuecomment-422032457
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, as far as the hashes are concerned: it's a difference I didn't know about `fetchpatch` and `fetchurl`. `fetchpatch` will normalize the patches, as documented, and the sha256 is the normalized patch. As far as those files are concerned, `fetchurl` should be the better alternative: they are already files and not generated data from source control (which `fetchpatch` seems to be built for).

I have also included the script I used to generate the file, and made it work more like the existing maintainers script; but made specially for this use. It might be wise to check into refactoring the maintainers script so it works using salsa.debian.org instead of the (apparently) problematic sources.debian.org url.
