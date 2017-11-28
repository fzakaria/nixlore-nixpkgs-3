From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 28 Nov 2017 04:16:01 +0000
Message-ID: <31150.c347408718@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-347408718
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I'm missing the `OSX_10_8` feature for native-tls. Is this the right way to amend the crate overrides?
```
let
  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};
  overrides = defaultOverrides // {
    security-framework = attrs: (defaultOverrides.security-framework or {}) // {
      features = ((defaultOverrides.security-framework or {}).features or []) ++ ["OSX_10_8"];
    };
    security-framework-sys = attrs: (defaultOverrides.security-framework-sys or {}) // {
      features = ((defaultOverrides.security-framework-sys or {}).features or []) ++ ["OSX_10_8"];
    };
  };
  crates = callPackage ./crates.nix {};
  my-pkg = crates.my_pkg_0_1_0.override {
    crateOverrides = overrides;
  };
```
(The crate overrides mechanism doesn't allow for applying different overrides to different versions of a crate?)

Do you know why Cargo is behaving differently here?
