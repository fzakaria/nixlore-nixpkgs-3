From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl overrides are discarded when pulled in via fetchpatch, but overrideAttrs are not
Date: Mon, 12 Aug 2019 01:19:09 +0000
Message-ID: <66499.c520278054@nixpkgs.nixlore.dev>
In-Reply-To: <66499@nixpkgs.nixlore.dev>
References: <66499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520278054
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also mention why I actually want to do that:

In my overlay, I want to have `libcurl` and `libkrb5` have static libraries (`.a` files).

So I do

```nix
{
    krb5 = previous.krb5.override {
      # Note krb5 does not support building both static and shared at the same time.
      # That means *anything* on top of this overlay trying to link krb5
      # dynamically from this overlay will fail with linker errors.
      staticOnly = true;
    };

    # Disable gss support, because that requires `krb5`,
    # which (as mentioned above) is a library that cannot build both
    # .a and .so files in its build system.
    # That means that if we enable it, we can no longer build the
    # dynamically-linked `curl` binary from this overlay.
    # But `fetchurl`, `fetchpatch` and so on by default depend on dynamically
    # linked `curl` binaries.
    curl = (previous.curl.override { gssSupport = false; }).overrideAttrs (old: {
      dontDisableStatic = true;
    });
}
```

See the dilemma? Having `krb5` `.a` files means there will be no `.so` files for it, which means `curl` can't find krb5 `.so` files, so I must disable that feature for `curl`.
