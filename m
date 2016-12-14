From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis-CI generates false-positives for Haskell packages
Date: Wed, 14 Dec 2016 09:31:52 +0000
Message-ID: <7304.c266986404@nixpkgs.nixlore.dev>
In-Reply-To: <7304@nixpkgs.nixlore.dev>
References: <7304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7304#issuecomment-266986404
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recursing into the `haskellPackages` is undesirable, IMHO, and I'd rather not do that. We could enable a `recurseIntoAttrs` in the context of `nox` though, i.e. by letting the tool evaluate Nixpkgs with an appropriate override configured.
