From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: respect meta.version in fetchurl output hash
Date: Sat, 14 Jul 2018 07:03:48 +0000
Message-ID: <43510.c405004423@nixpkgs.nixlore.dev>
In-Reply-To: <43510@nixpkgs.nixlore.dev>
References: <43510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43510#issuecomment-405004423
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That breaks the current build-fail-copy-paste hash update by adding extra hash convert step. However we can add new outputHashAlgo
```
 src = fetchurl {
    url = "https://github.com/graknlabs/grakn/releases/download/v${version}/grakn-dist-${version}.tar.gz";
    outputHashAlgo = "strcrypt-sha256";
    strcrypt-sha256 = strcrypt name "0hjsfj0m80nhd6mdj2m3razamqhqavpvjx80v1nsgfrypp4lr88f";
  };
```
But even then, fetchurl should know `name` argument.

On other note, it will promote usage of automated updaters.
