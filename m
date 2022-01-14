From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Fri, 14 Jan 2022 11:12:43 +0000
Message-ID: <19965.c1013027844@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-1013027844
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be broken again on master, could we reopen this issue?

```
nix path-info -sh $(nix-store -qR $(nix-build -A openssl.bin))
/nix/store/176gh50y24c0lx2bnnmsvf9wazb73php-coreutils-9.0          1.8M
/nix/store/5b40cks3m9nhkxiy4g9jsaqbp1vipc6g-attr-2.5.1            78.7K
/nix/store/6wcdxh3h5jp9qgrccq3n71wnalca5mf5-perl-5.34.0           53.1M ***
/nix/store/f472rqx45rdhq2dl8xhjlwwj56wjpjsj-openssl-1.1.1m-bin   760.5K
/nix/store/nq7z9djyxaj6j7w9mgp94a6sds1jppi4-libidn2-2.3.2        254.7K
/nix/store/rf9d67pk49l2sq26qiwwp1wl727qf11f-acl-2.3.1            108.9K
/nix/store/s9qbqh7gzacs7h68b2jfmn9l6q4jwfjz-glibc-2.33-59         29.8M
/nix/store/y8v9k1mjr73ns140bfzfyf3sm5avh4gc-openssl-1.1.1m         4.0M
/nix/store/ymr28y3gfbjp25cwn7nqihbciasxxgna-libunistring-0.9.10    1.6M
```

I notice that this was fixed for the cross-compiling case in https://github.com/NixOS/nixpkgs/pull/115911. But what about the non cross-compiling case when using something like `nodejs-slim`?

There's an [assert](https://github.com/NixOS/nixpkgs/blob/c1d77e4dd1c05cfd7efe6b0ecff001514e48c867/pkgs/development/libraries/openssl/default.nix#L12) keeping you from overriding the `withPerl` arg that was added. I'd suggest this assert should be removed to use with things like `nodejs-slim` where you know you don't need `c_rehash`.
