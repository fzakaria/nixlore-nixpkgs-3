From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 02 Aug 2018 18:43:47 +0000
Message-ID: <42721.c410028459@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-410028459
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think the ctest stuff is good just that it shouldn't need the if statement. Just like this is what we do in other places:

```
     ctest -j $NIX_BUILD_CORES --output-on-failure -E smpi-replay-multiple
```
