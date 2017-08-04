From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gnustep-make on osx 10.12
Date: Fri, 04 Aug 2017 20:51:22 +0000
Message-ID: <27946.c320350299@nixpkgs.nixlore.dev>
In-Reply-To: <27946@nixpkgs.nixlore.dev>
References: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946#issuecomment-320350299
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this same issue previously but can't reproduce it right now. Hydra has the same issue though:

https://hydra.nixos.org/build/57646187/nixlog/1

Here's the diff that caused it to fail:

https://hydra.nixos.org/api/scmdiff?rev2=feeed410ffff620897f61a2beead9415c2e38ef1&rev1=b2608b891062dcc95e50f00c304b297a727adf97&branch=&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&type=git

Maybe it is somehow related to changes in stdenv and cross compilation.
/cc @Ericson2314 maybe?
