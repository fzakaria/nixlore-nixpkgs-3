From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Sat, 27 Jan 2018 15:22:31 +0000
Message-ID: <34086.c360991748@nixpkgs.nixlore.dev>
In-Reply-To: <34086@nixpkgs.nixlore.dev>
References: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-360991748
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I may have wrapped my head around this one.  The final bootstrap stage (provide by _stdenv/linux/default.nix_) provides the following `stdenv.overrides`overlay to the `stdenvOverrides` overlay (provide by _stage.nix_) which passes the previous  stages `stdenv` tools through.  

```nix
      overrides = self: super: {
        inherit (prevStage)
          gzip bzip2 xz bash coreutils diffutils findutils gawk
          glibc gnumake gnused gnutar gnugrep gnupatch patchelf
          attr acl paxctl zlib pcre;
      } // lib.optionalAttrs (super.targetPlatform == localSystem) {
        # Need to get rid of these when cross-compiling.
        inherit (prevStage) binutils binutils-raw;
        gcc = cc;
      };
```

The problem with this is the  previous stages `stdenv` tools  have  already had the overlay stack  applied to them.  Bringing them forward into the next stage results in the all the overlay stack following `stdenvOverrides` (which is currently `[ configOverrides ] ++ overlays`) being applied to them again.

Note that this is  actually a general issue for the whole bootstrapping `stdenv.overrides`  overlay system.  Any tools brought forward from the previous stage via the `stdenv.overrides` is going to suffer  from this and windup with the remainder of the overlay stack applied again to them.

Possibly `stdenvOverrides`  should always be at the end of overlays list in _stage.nix_.  If  it is only used to bring packages forward, this could be valid as previous packages will already have the overlays applied to them.    I don't  know if this is correct, but I'll submit a pull request.
