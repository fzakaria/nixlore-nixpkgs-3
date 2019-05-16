From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Issue 61250 coreutils disable test on musl
Date: Thu, 16 May 2019 18:05:54 +0000
Message-ID: <61471.c493173162@nixpkgs.nixlore.dev>
In-Reply-To: <61471@nixpkgs.nixlore.dev>
References: <61471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61471#issuecomment-493173162
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for this PR, I would prefer using upstream patch if possible... is it correct that the best patch available is the one from the mailing list?

@dtzWill Right now there's no upstream patch; I understood the posted one as "here's a patch, can you try it", and it looks reasonable to me, but I wouldn't call it upstream just yet.

I just gave a super quick shot with

```
         ++ optional stdenv.hostPlatform.isMusl (fetchpatch {
            url = https://lists.gnu.org/archive/html/coreutils/2019-05/txtrygo35HvcI.txt;
            name = "0001-tests-avoid-false-positive-in-date-debug-test.patch";
            sha256 = "1zg9m79x1i2nifj4kb0waf9x3i5h6ydkypkjnbsb9rnwis8rqypa"; # made up
         })
```

but somehow `fetchpatch` doesn't work in this file, I get

```
error: anonymous function at /home/niklas/src/haskell/static-haskell-nix/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta', at /home/niklas/src/haskell/static-haskell-nix/nixpkgs/pkgs/build-support/fetchpatch/default.nix:14:1
```

`fetchurl` works as normal.

Do you want me to use

```
         ++ optional stdenv.hostPlatform.isMusl (fetchurl {
            url = https://lists.gnu.org/archive/html/coreutils/2019-05/txtrygo35HvcI.txt;
            sha256 = "0blllqds5vkk16nahnakh8krqkk34x6i8hzlvkxbvlkkm79r5214";
         })
```

?

>  I wonder if coreutils should have `tzdata` included in `buildInputs`, so that these are actually executed in sandboxed mode?

@tobim Sounds like a reasonable idea, more tests being run sounds good. `checkInputs` as @dtzWill says seems like the right place for it. You need to check though if that helps as the functionality _may_ look in `/etc` only, I'm not sure. In any case, that's for a different PR, do you want to take that item @tobim? As I'm quite busy with the swathe of small musl related fixes.
