From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 16 Dec 2018 01:35:21 +0000
Message-ID: <52255.c447610795@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447610795
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having [added](https://github.com/NixOS/nixpkgs/pull/52255/commits/fa39fa4033841539601786458c399a1fca74b2e7#diff-c90b207a56851dba68c66cf16a911e8eR65) the forgotten `GhcLibHcOpts = -g3` and `GhcRtsHcOpts = -g3` entries, I get this error when building GHC `8.2.2` with nix's `8.2.2-binary`:

```
/build/ghc1518_0/ghc_4.s: Assembler messages:

/build/ghc1518_0/ghc_4.s:1719:0: error:
     Error: invalid operands (.debug_frame and .note.GNU-stack sections) for `-'
     |
1719 |         .uleb128 1f-.-1
     | ^
```
