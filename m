From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargoSha256 mismatch when it shouldn't - mismatches on it's own suggested sha
Date: Thu, 07 May 2020 01:01:09 +0000
Message-ID: <87081.c624969004@nixpkgs.nixlore.dev>
In-Reply-To: <87081@nixpkgs.nixlore.dev>
References: <87081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87081#issuecomment-624969004
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed bug report with the easy reproduce!  This is indeed a bug in the Rust builder.

The issue is that the builder is just using `diff` at the cmdline, without specifying whose diff.  Your build input is causing it to find `llvmPackages.binutils`'s `diff` instead of the standard unix utility.

A workaround you can do for your package now is to add `diffutils` to the front of your `nativeBuildInputs`.  

As an extra tip, when you want to build Rust with clang, you need to set `LIBCLANG_PATH`.  A fully working expression for your package is thus:

```nix
{ stdenv, fetchFromGitHub, rustPlatform, llvmPackages, pkg-config, openssl, diffutils }:

rustPlatform.buildRustPackage rec {
  pname = "hors";
  version = "0.6.2";

  src = fetchFromGitHub {
    owner = "WindSoilder";
    repo = pname;
    rev = "v${version}";
    sha256 = "1ssiflkaclcql41prrmyg3ndpnykhxnysj1zq3v5rv023bvsf50m";
  };

  cargoSha256 = "14i18vngfn27g006rakhfz6ajvmi5b8rxmy016i23kb42gya0xyi";

  nativeBuildInputs = [
    # TODO: Workaround for llvmPackages.bintools shadowing `diff`. Remove once
    # buildRustPackage is fixed.
    diffutils
    llvmPackages.libclang
    llvmPackages.clang
    llvmPackages.bintools
    pkg-config
  ];

  buildInputs = [
    openssl
  ];

  LIBCLANG_PATH = llvmPackages.libclang + "/lib";

  meta = with stdenv.lib; {
    homepage = "https://github.com/WindSoilder/hors/";
    description = "Instant coding answers via the command line (howdoi in rust) ";
    license = licenses.gpl3;
  };
}
```
(Well, fully working except that the test cases fail!)

The systemic fix is going to have to work its way through `staging`, it's a change to the Rust package builder and will cause a lot of recompilation, but you should be unblocked with the above.
