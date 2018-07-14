From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sat, 14 Jul 2018 01:20:24 +0000
Message-ID: <43369.c404988584@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404988584
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill This looks ultra promising, with your PR on my project the binary size of the static exe also seems to have gone way down:

Before (https://github.com/nh2/static-haskell-nix/tree/9f5351aefda0ddc3c1e8482b4acfbb8077323485):

```
14M	/nix/store/0dsc67qhb1s5sa3f0rkmvan5ngqmazs8-blank-me-up-0.1.0.0-x86_64-unknown-linux-musl/bin/blank-me-up
```

After (your PR):

```
2.7M	/nix/store/73fh9133xfq88wl7za24x0z1mwfgw615-blank-me-up-0.1.0.0/bin/blank-me-up
```

Pretty fantastic size reduction!

I don't know what's the reason; I tried to compare the binaries but unfortunately they are stripped (see also https://github.com/NixOS/nixpkgs/issues/43506) so I can't easily compare the symbols present, so I have to rebuild the old one again in a non-stripped fashion which will have to wait until tomorrow because I GC'd the musl-GHC.
