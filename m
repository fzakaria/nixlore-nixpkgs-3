From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl overrides are discarded when pulled in via fetchpatch, but overrideAttrs are not
Date: Mon, 12 Aug 2019 00:42:17 +0000
Message-ID: <66499.c520275158@nixpkgs.nixlore.dev>
In-Reply-To: <66499@nixpkgs.nixlore.dev>
References: <66499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520275158
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To repro this:

```bash
git clone --recursive https://github.com/nh2/static-haskell-nix.git -b nixpkgs-66499-problem-repro-curl-override-discarded
cd static-haskell-nix
NIX_PATH=. nix-build --no-link survey/default.nix --arg disableOptimization true -A pkgs.libdrm
```

(this is the branch in https://github.com/nh2/static-haskell-nix/pull/45)

---

It prints

```
...
trace: gssSupport true
these derivations will be built:
  /nix/store/bkk1f6ls0rm6xz4l2fyy9gxlzlfafy7x-curl-7.64.1.drv
  /nix/store/2hcg7wnzyqamdy68y1rhcpqf0gap1jl9-musl-ioctl.patch.drv
  /nix/store/150vlxnw31ida8wr45fknywjm8kkn7hs-libdrm-2.4.97.drv
building '/nix/store/bkk1f6ls0rm6xz4l2fyy9gxlzlfafy7x-curl-7.64.1.drv'...
...
configuring

gssSupport true

exiting
builder for '/nix/store/bkk1f6ls0rm6xz4l2fyy9gxlzlfafy7x-curl-7.64.1.drv' failed with exit code 1
```

And

```
% nix show-derivation /nix/store/bkk1f6ls0rm6xz4l2fyy9gxlzlfafy7x-curl-7.64.1.drv | grep -E 'configureFlags|makeFlags'
      "configureFlags": "--without-ca-bundle --without-ca-path --with-ca-fallback --disable-manual --with-ssl=/nix/store/c7ax9w05g2vp36wm0j695fbh89dma2rq-openssl-1.0.2r-dev --without-gnutls --with-libssh2=/nix/store/a6crgyyg9v9splnidqmz2530q888cf6l-libssh2-1.8.2-dev --disable-ldap --disable-ldaps --without-libidn --without-brotli --with-gssapi=/nix/store/q82pls5sglxi3bi49r7m736kz01pqmkc-libkrb5-1.17-dev",
      "makeFlags": "curl_LDFLAGS=-all-static V=1",
```

shows that my `makeFlags` from [here](https://github.com/nh2/static-haskell-nix/pull/45/commits/6bc84ad1a27b4340902736899d48c9dc29260cad#diff-5a873d92c00133aa8d3f0a425a93aac2R630) made it in but `--with-gssapi` is given even though I give `gssSupport = false` [here](https://github.com/nh2/static-haskell-nix/pull/45/commits/6bc84ad1a27b4340902736899d48c9dc29260cad#diff-5a873d92c00133aa8d3f0a425a93aac2R587).
