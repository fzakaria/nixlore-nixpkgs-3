From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 11:50:38 +0000
Message-ID: <73443.c554982910@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554982910
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that renaming the compiler is the culprit and renaming the tarball does no harm per my test case.

much thanks to @cdepillabout, being so gracious and helpful, actually not only you helped analyze the situation here I'm experiencing, I also benefit a lot after reading the https://github.com/cdepillabout/nix-cabal-example-project you shared, I establishes better practice and gained deeper understanding for internal details about haskelling with nix.

and for the concern led me to do my own `callPackage`, it's non-issue as either `nix-shell -A 'haskellPackages.hadui.env' '/path/to/hadui'` or `nix-shell -E 'with import '/path/to/hadui' {}; haskellPackages.shellFor {packages=p: [p.hadui];}'` will work out, as @cdepillabout suggested. it should be me to have omitted `.env` in the `-A` form earlier, to have caused the failure. by following all suggestions from @cdepillabout , all work so far so good.

thanks again to @cdepillabout , please close this issue whenever you see fit.
