From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [PoC] fetchurl: use Software Heritage as a content addressable mirror
Date: Mon, 08 Jul 2019 19:05:18 +0000
Message-ID: <53787.c509352304@nixpkgs.nixlore.dev>
In-Reply-To: <53787@nixpkgs.nixlore.dev>
References: <53787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53787#issuecomment-509352304
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl it seems to be a pain to translate hash in bash! There are several hash types (`md5`, `sha256`, `sha512`) and the base32 encoding is not trivial (https://github.com/NixOS/nix/blob/master/src/libutil/hash.cc#L173)!
So, instead we could add a builtin such as `hashToBase16` that takes a hash and returns its base16 representation.
But to start, I would suggest to break the cycle by ignoring the Software Heritage fallback for Nix itself. We could for instance add an extra arg `enableSoftwareHeritageFallback ? true` to fetchurl and override it to `false` for the Nix package. For all other packages, we could then use `nix-hash` for the hash translation.
