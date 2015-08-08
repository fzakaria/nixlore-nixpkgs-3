From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callPackage_i686 is counter-intuitive with parameter overrides
Date: Sat, 08 Aug 2015 19:49:46 +0000
Message-ID: <9170.c129040987@nixpkgs.nixlore.dev>
In-Reply-To: <9170@nixpkgs.nixlore.dev>
References: <9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9170#issuecomment-129040987
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`barpkg_baz` is resolved in the package set that contains `callPackage_i686`, not in the one that `callPackage_i686` constructs to resolve implicit arguments. It's not easy to remedy that without changing the function's signature, IMHO.
