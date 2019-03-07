From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in evaluation failures
Date: Thu, 07 Mar 2019 01:38:14 +0000
Message-ID: <56994.c470347842@nixpkgs.nixlore.dev>
In-Reply-To: <56994@nixpkgs.nixlore.dev>
References: <56994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56994#issuecomment-470347842
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij, while I am super intrigued by your proposal in #56227 (and to quote your own self, *If stuff like this isn't cool, then I don't know what is*!), would adding an ellipsis to `libressl`'s args list be completely unacceptable? That fix is nice and tiny. And AFAICT, this problem is quite specific to the way you have configured `fetchurl` in `all-packages.nix`. Or is this a pattern?

Alternatively, in the same way that using a global `libressl` override, at least until #56067, had a "surprise" extra requirement that you apply it like:
```
openssl = pkgs.libressl_2_8.override { fetchurl = pkgs.stdenv.fetchurlBoot; };
```
could we simply note that to make this work, you need to also add an additional override to `fetchurl` itself to "put back" your changes from #56067 (I think this would be possible, right? Although a little fiddly).

Then, when a real solution comes along, we could adopt it.
