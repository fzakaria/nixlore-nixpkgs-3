From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sat, 14 Jul 2018 02:44:11 +0000
Message-ID: <43369.c404993093@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404993093
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now also built the same excutable with `stack` on `lts-12.0`.

* stack build with `ld-options: -static`: `15 MB`
* stack build without `ld-options: -static`: `13 MB`

When building all dependencies with `-split-sections` (using `rm -r ~/.stack/snapshots/x86_64-linux/lts-12.0 && stack clean --full && stack build "--ghc-options=-split-sections"`), I get instead:

* stack `-split-sections` build with `ld-options: -static`: `21 MB`
* stack `-split-sections` build without `ld-options: -static`: `19 MB`

(all these exes are stripped)

But with our way, it's only 2.7 MB!

**So it seems we have found a way that makes executables _significantly_ smaller than the current standard way of building Haskell (4x smaller in this case)!**
