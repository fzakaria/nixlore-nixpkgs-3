From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Tue, 30 Aug 2016 09:54:46 +0000
Message-ID: <18102.c243390770@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243390770
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I can confirm: 

```
 % nix-build . -A rustBeta.cargo  --check --option use-binary-caches false
output path ‘/nix/store/m4i9jf6f5nav8wzg1fsns4gl2n9378jv-cargo-beta-2016-07-25-fetch’ has r:sha256 hash ‘1p1ygabg9k9b0azm0mrx8asjzdi35c5zw53iysba198lli6bhdl4’ when ‘055ky0lkrcsi976kmvc4lqyv0sjdpcj3jv36kz9hkqq0gip3crjc’ was expected
```

`fetch-cargo-deps` seems to mirror what `nix-prefetch-git` does to make clones reproducible. I wonder if we could just remove `.git` entirely and be done with it.
