From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Thu, 10 Jan 2019 14:47:33 +0000
Message-ID: <53754.c453120618@nixpkgs.nixlore.dev>
In-Reply-To: <53754@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#issuecomment-453120618
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Right now `fetchurl` source says «and work on SSL without a certificate (this isn't a security problem because we check the cryptographic hash of the output anyway)»; `nix-prefetch-url` does verify TLS certificate, and `builtins.fetchurl` does unless hash is specified.

(By the way, `nix-prefetch-url` supports `'<nixpkgs> -A something.src` which I got reminded about by checking Nix source of `nix-prefetch-url` — it is described in the Nix reference but not mentioned in the Nixpkgs manual)

@edolstra The idea of documenting fake hashes as the primary way of obtaining the correct hash is a bit of a last straw here.

@Synthetica9 Yes, but SHA-256 is 256 bits i.e. 64 4-bit nibbles, SHA-512 is 512 bits i.e. 128 nibbles, and MD5 is either something shorter (i.e. 32 nibbles, which is correct) or a reason to reconsider the idea of adding a new MD5-hashed entry…
