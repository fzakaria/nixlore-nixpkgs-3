From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 14 Aug 2016 16:39:39 +0000
Message-ID: <10851.c239683219@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-239683219
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh wrote:

> What's stopping this from merging?

@edolstra approval on the fact that this is the way to go, even if not all packages are working perfectly yet.

Ideally I wanted to go through all packages, but I probably too slow, and hardly fully motivated for periods as long as this would required, but this is not mandatory as we can merge this as a disabled feature first, and start experiment with it.

Unfortunately, fixing glibc issue noted by @edolstra would probably require some mass-rebuild changes.
I yet have to investigate it deeper, but I fear that this is related to our bootstraping mechanism of the stdenv, which builds all packages against an unpacthed version of the glibc coming from the last stage of the bootstrapped stdenv.

Otherwise, I am glad to see that this change can still merge without conflicts.

Note, this is disabled by default, and only enabled by the nixpkgs tests, so there is no risk at merging this branch right now.

@vcunat wrote:

> Important security updates tend to get a full rebuild of **nixos small channels** within 24h. Most CVEs don't even get noticed/patched in nixpkgs that fast.

… and let everybody recompile their systems for ages?
