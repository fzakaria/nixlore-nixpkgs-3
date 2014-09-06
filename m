From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [WIP] Improving ati_unfree support
Date: Sat, 06 Sep 2014 11:57:05 +0000
Message-ID: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcWeber 
@offlinehacker 

Done some work towards improving ATI unfree driver support. I've updated the driver to 14.4 (probably breaking support for numerous old cards), separated it into it's own module under nixos, and attempted to get 32bit libs working (currently only tested under 64bit linux). Working on [this branch](https://github.com/nathanielbaxter/nixpkgs/tree/dev/ati-drivers).

I'm testing on 64bit linux with an R9 270X, using the linuxPackages_latest - 3.16.1 - kernel from nixpkgs master. I'm using wine (running warframe) and steam (various games) for final testing purposes.

TODO:
- [x] Fix impurities.
- [x] Cleanup the builder.sh file.
- [ ] Check/fix support on 32bit linux.
- [x] Test with all nixpkgs kernels.
- [ ] Test with more graphics cards.
- [x] Check patches used by gentoo, which are necessary?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3989
