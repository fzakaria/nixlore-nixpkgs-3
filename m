From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: put patches in all derivations
Date: Wed, 17 Apr 2019 20:07:12 +0000
Message-ID: <59755.c484241313@nixpkgs.nixlore.dev>
In-Reply-To: <59755@nixpkgs.nixlore.dev>
References: <59755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59755#issuecomment-484241313
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few more "standard" flags that often need to be composed. For instance, I would like to put these flags in make-derivation.nix like:

- buildFlags
- makeFlags
- installFlags
- checkFlags
- installCheckFlags

We don't want to go too crazy with this. Things like flags for cmake, meson, etc. may not make sense in make-derivation.
