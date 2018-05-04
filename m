From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: apt-proxy equivalent for NixOS?
Date: Fri, 04 May 2018 00:39:31 +0000
Message-ID: <39851.c386477721@nixpkgs.nixlore.dev>
In-Reply-To: <39851@nixpkgs.nixlore.dev>
References: <39851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39851#issuecomment-386477721
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A caching proxy would probably do the trick.  IIRC someone implemented one specifically for Nix (at least experimentally).

Nix 2 has a flag for binary-stores to use a local path for caching nars-- undocumented AFAIK, and perhaps intentionally undocumented.  But might help: https://github.com/NixOS/nix/blob/47ad88099b1cd2b19bdf3eef35c21baf35cc7e82/src/libstore/binary-cache-store.hh#L21

Using that as a parameter to the binary cache store of cache.nixos.org, pointed at a shared volume mounted from host? Something like that might do the trick.  YMMV, good luck!
