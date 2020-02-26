From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 26 Feb 2020 00:03:32 +0000
Message-ID: <79975.c591151576@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591151576
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eraserhd does the package have unicode filenames?  You may be hitting https://github.com/NixOS/nix/issues/847, though that would impact you equally on either fetcher.  

I've seen this in the wild recently with https://github.com/NixOS/nixpkgs/pull/80583/files.  In that particular case, the non-ASCII filename that causes hash invalidations on MacOS happens to be in a test case, so we can just patch it away by deleting the test case filename without materially impacting the build.  If you find a non-ASCII filename that can't just be nuked like that, then unfortunately you'll have to do something like:

```nix
cargoSha256 = if stdenv.isDarwin then "XXX" else "YYY";
```
(Again on either fetcher implementation, since it's an Apple filesystem issue for fixed-output derivations with unicode filenames on Mac in general, unfortunately.)
