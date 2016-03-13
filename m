From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pelican: Fix hash, disable broken tests
Date: Sun, 13 Mar 2016 12:33:57 +0000
Message-ID: <12983.c195948625@nixpkgs.nixlore.dev>
In-Reply-To: <12983@nixpkgs.nixlore.dev>
References: <12983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12983#issuecomment-195948625
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a bit closer by running `nix-hash` to track down the difference, it seems to originate from a file name which has non-ascii characters in its name. 

The path is `pelican/tests/output/custom_locale/posts/2010/décembre`.

I did generate hashes with a for loop and observed that the result slightly differs when I am in `pelican/tests/output/custom_locale/posts/2010`.

This is my little test loop:

```
for x in *; do printf "%30s %s\n" $x $(nix-hash --type sha256 --base32 $x); done | sort -bf > ~/wo/nix-misc/pr-12983-hashes-pelican/hashes-06-darwin
```

I'll check if my tools are up to date, maybe this got already addressed. If that does not help, then I'll try to create a super small case which reproduces this problem. This does not seem to be python related and changing the hash seems to be the wrong reaction to this problem.
