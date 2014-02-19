From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium-libpdf and pepper-flash support
Date: Wed, 19 Feb 2014 23:57:05 +0000
Message-ID: <1733.c35567154@nixpkgs.nixlore.dev>
In-Reply-To: <1733@nixpkgs.nixlore.dev>
References: <1733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1733#issuecomment-35567154
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken your initial work and was able to wrap the PDF viewer without creating an additional wrapper, instead I just modify the existing wrapper. Although, I guess the result is not very idiomatic... See wizeman/nixpkgs@3b008e6e1a74ab1b7285dae869f90d86e6314ac6 .

I am planning to:
- make chromium/update.sh generate the hashes for the RPMs (and write them to sources.nix)
- make libpdf.nix use sources.nix to get the version and hashes

I am also planning to add pepper flash, if nobody gets to it in the mean time.
