From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Mon, 20 Aug 2018 22:34:25 +0000
Message-ID: <43865.r147847512@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#pullrequestreview-147847512
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Infinisil cool compiler!

The fact that futhark is a Haskell package is an implementation detail. To install it users should just have to specify `futhark` instead of `haskellPackages.futhark`.

Note that we also do this for most other Haskell executables. Like those other Haskell executables we should also override futhark with `haskell.lib.justStaticExecutables` to
reduce closure size.

I made these changes in: https://github.com/LumiGuide/nixpkgs/commit/5ba57d552090eeb029ff2bfd6ddd707542420902. You may want to merge that into your branch or I can also do it if you like.

Offtopic: note that in https://github.com/NixOS/nixpkgs/pull/45406 I'm disabling library profiling for `justStaticExecutables` meaning that once that is merged `futhark` will build much quicker.
