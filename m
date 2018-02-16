From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 15:54:53 +0000
Message-ID: <35032.c366274823@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366274823
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, in our code `overrideAttrs` has been used to change the `outputs` attribute.

The generic build branches on `args.outputs` if it's provided: https://github.com/NixOS/nixpkgs/pull/35040/files#diff-360bed088faac7580cee137eeffb39e0R194

So I guess the other option would be to remove the branch and disallow the use-case. Or add `outputs` and an explicit argument.
