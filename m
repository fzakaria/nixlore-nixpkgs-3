From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sat, 09 May 2020 08:17:46 +0000
Message-ID: <85542.c626127409@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-626127409
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know much about Nix, but (assuming we manage to build Rust deterministically), could we define two derivations (one bootstrapping from source+rustc and the other from pre-built binaries) and declare their outputs' hash in such a way they can be used interchangeably (with a switch in the config) without rebuilding all their reverse dependencies?
> ie. mostly replace the hash of the derivation with a hash of its output
> 
> This would be similar to having two variants of `fetchUrl` with different URLs but the same `sha256`

No we cannot since the output hash between the two will be different and not stable since it changes with different inputs.
