From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails for projects with no dependencies in Cargo.toml
Date: Mon, 09 May 2022 19:53:23 +0000
Message-ID: <22737.c1121512980@nixpkgs.nixlore.dev>
In-Reply-To: <22737@nixpkgs.nixlore.dev>
References: <22737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22737#issuecomment-1121512980
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this still happens. The `elfcat` package fails to build (from [Hydra](https://hydra.nixos.org/build/176058059/nixlog/2)):
```
unpacking sources
unpacking source archive /nix/store/y61ycffrys6xjvgfhhhi8s2fidaz43ga-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
There is no dependency to vendor in this project.
Traceback (most recent call last):
  File "/nix/store/9cqhrbp7v53q98ly12gzpsqck1cxzqvp-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/9cqhrbp7v53q98ly12gzpsqck1cxzqvp-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
```
It has [`cargoSha256 = null`](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/tools/misc/elfcat/default.nix#L14=) so I imagine this was working earlier and then regressed.
