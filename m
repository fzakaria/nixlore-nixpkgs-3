From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 23 May 2019 13:47:58 +0000
Message-ID: <43795.c495225882@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-495225882
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A flag to compile everything with `-O0` is now available for faster building.

When doing this, I found multiple big bugs in various Haskell packages that occur on `-O0` or in `ghci`:

* https://github.com/bos/blaze-textual/issues/11 A logic bug in e.g. `toByteString (integral (-128 :: Int8))` giving `"-\176"`
* https://github.com/bos/double-conversion/issues/26 incorrect handling of `NaN` when interfacing with FFI
* https://github.com/vshabanov/HsOpenSSL/issues/44 - apparently up to segementation fault (note this is a security relevant lib)
