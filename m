From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] patchutils: 0.3.3 -> 0.3.4, keep 0.3.3 for fetchpatch
Date: Tue, 16 Apr 2019 21:49:21 +0000
Message-ID: <59422.c483856982@nixpkgs.nixlore.dev>
In-Reply-To: <59422@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422#issuecomment-483856982
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with `fetchpatch` from `aacgain` by changing the hash within the fetchpatch statement. After that I tried running the build and it came up with the same hash every time:
```
hash mismatch in fixed-output derivation '/nix/store/8vvimzv9a47rl56j400c8i97yrmbszk6-fix_missing_ptr_deref.patch':
  wanted: sha256:1cq7r005nvmwdjb25z80grcam7jv6k57jnl2bh349mg3ajmslbqa
  got:    sha256:1cq7r005nvmwdjb25z80grcam7jv6k57jnl2bh349mg3ajmslbq9
```

This seems safe to use now for `fetchpatch`.
