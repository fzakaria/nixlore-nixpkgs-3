From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Mon, 05 Mar 2018 14:17:45 +0000
Message-ID: <16182.c370432535@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-370432535
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into this today... I don't understand why out-less derivations would be too uncommon to be not worth supporting. That's going to be pretty much any non-FHS derivation that makes more than one logical "thing". Even for FHS derivations, they shouldn't always need it.  Take "curl" for example: all the subdirectories except for "lib" get an output with their namesake (lib gets "out"), which feels weird.
