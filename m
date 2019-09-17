From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Tue, 17 Sep 2019 09:55:54 +0000
Message-ID: <41069.c532150739@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-532150739
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is:

- justStaticExecutables creates a new derivation by telling haskell not to compile the library part and just removing all the rest

- enableSeparateBinOutput tells haskell build system to put executables into separate output, so the package doesn't need to build twice (once for libraries and once for cli usage)
