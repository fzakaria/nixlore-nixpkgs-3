From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Tue, 31 Mar 2020 19:00:16 +0000
Message-ID: <83111.c606812631@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-606812631
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I underestimate my own masochism: H2O might not have a real language but it does have OpenSSL to hand! Updated to match the Caddy patch, and I'm going to look into adjusting the nginx patch too. This also means the `storeHashLength` definition can be dropped. Benchmarks:
```
nixpkgs:       198503.90 req/s, 243.83MB/s
initial patch: 192906.03 req/s, 236.96MB/s
current patch: 198045.72 req/s, 243.08MB/s
```
H2O is really fast! Fun fact: OpenSSL doesn't let you do SHA512/224 or BLAKE2b hashing without either a heap allocation for each digest or piping around a silly `EVP_MD_CTX *` everywhere (and that that type includes, um, [a vtable](https://github.com/openssl/openssl/blob/OpenSSL_1_1_1/crypto/evp/evp_locl.h#L12-L22)). I just used the much simpler but technically deprecated SHA-512 interface; I don't find [the upstream advice](https://www.openssl.org/docs/man1.1.1/man3/EVP_DigestInit.html#NOTES) terribly convincing:

> The **EVP** interface to message digests should almost always be used in preference to the low level interfaces. This is because the code then becomes transparent to the digest used and much more flexible.

especially when it shares a manual page with:

> <dl>
> <dt>EVP_MD_pkey_type()</dt>
> <dd>Returns the NID of the public key signing algorithm associated with this digest. For example EVP_sha1() is associated with RSA so this will return **NID_sha1WithRSAEncryption**. Since digests and signature algorithms are no longer linked this function is only retained for compatibility reasons.</dd>
> </dl>

@GrahamcOfBorg test caddy2-etag h2o-etag
