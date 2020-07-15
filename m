From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Wed, 15 Jul 2020 13:43:17 +0000
Message-ID: <41069.c658775882@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-658775882
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xave Both of those are libraries without executables and should be installed with `haskellPackages.ghcWithPackages (p: [ p.regex-base p.regex-posix ])`, otherwise ghc won't detect them anyways. For executables, the trick is to use `haskell.lib.justStaticExecutables haskellPackages.programName` as mentioned above.

But yes, I agree that it is a bit annoying.
