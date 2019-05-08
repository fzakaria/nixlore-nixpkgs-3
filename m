From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide regulatory.db info via /lib/firmware when supported
Date: Wed, 08 May 2019 16:13:44 +0000
Message-ID: <57053.c490550885@nixpkgs.nixlore.dev>
In-Reply-To: <57053@nixpkgs.nixlore.dev>
References: <57053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57053#issuecomment-490550885
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to hijack the thread but my problem may be related.
Recently, not sure why, I can't connect to an AP I previously could connect to so I suspect it's my machne (my phone can still access it), thus I've been looking at wifi information.
I used to have a plain error then I added `udev.packages = [ pkgs.crda ];` while now it at least attempt to connect:
```
[    5.428896] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
[    5.428898] cfg80211: failed to load regulatory.db
```
so I wonder if it's expected on nixos ?

NB: it's annoying all these errors when building kernels. do others have it too (I should probably look at hydras rather...
```
modinfo: ERROR: Module alias enable_fbc=1 not found.
modinfo: ERROR: Module alias enable_psr=2 not found.
depmod: WARNING: could not open modules.order at /nix/store/2bavdfzx904lyxzyj79avw111sgd1k78-linux-4.19.40-modules-shrunk/lib/modules/4.19.40: No such file or directory
depmod: WARNING: could not open modules.builtin at /nix/store/2bavdfzx904lyxzyj79avw111sgd1k78-linux-4.19.40-modules-shrunk/lib/modules/4.19.40: No such file or directory
building '/nix/store/hrqmhqypk383229adsv79h07g3cv4gdh-stage-1-init.sh.drv'...
```
