From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 29 Nov 2017 21:48:53 +0000
Message-ID: <31150.rc153925077@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153925077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,125 @@ checksum can be then take from the failed build.
> [...]
> +
> +```
> +let
> +  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};
> +  overrides = defaultOverrides // {
> +    hello = attrs: {
> +      buildInputs = [ myPackage ];
> +    };

This example might also help people:

 ```
  imaginary-timezone-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "1.0")  {
    postPatch = ''
      substituteInPlace lib/zoneinfo.rs \
        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
    '';
  };
```
