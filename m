From: "pallavagarwal07" <pallavagarwal07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Tue, 13 Feb 2018 19:07:45 +0000
Message-ID: <32659.c365370710@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-365370710
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, for future reference, I think I managed to get it to work as follows:

```
paths="$(curl -L https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-18.03pre127302.e860b651d6e/store-paths.xz | xz -d)"                              
echo "$paths" | xargs -L 200 -P 5 nix-store --max-jobs 20 --realise  
```

`nix-store` honors max-jobs, so the download is pretty fast now. I just hope serving via `nix-serve` is fast enough to be used as a mirror. `realise` doesn't download packages already present, so should be trivial to update the packages.
