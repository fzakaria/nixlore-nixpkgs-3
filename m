From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.libffi fails in test suite
Date: Wed, 12 Feb 2020 12:26:33 +0000
Message-ID: <79863.c585182089@nixpkgs.nixlore.dev>
In-Reply-To: <79863@nixpkgs.nixlore.dev>
References: <79863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79863#issuecomment-585182089
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` comes up with 2476d6decabf1be63151dd94be15e87fad52fb0b as the first bad commit:

```
$ git bisect log
git bisect start
# bad: [8cc8b3b235368fad651229cfe9037cd236982f70] Merge pull request #73777 from doronbehar/package-brotab
git bisect bad 8cc8b3b235368fad651229cfe9037cd236982f70
# good: [82875a20ba444110396f95537b18247898e40e22] wasm-bindgen-cli: 0.2.57 -> 0.2.58
git bisect good 82875a20ba444110396f95537b18247898e40e22
# good: [cd27940df06d39353bd47c2cea096e9c8c026591] Merge pull request #78188 from andir/buildRustCrate-support-rlib
git bisect good cd27940df06d39353bd47c2cea096e9c8c026591
# good: [f4f39fc8248ea89f50c08259154f48a7ceda9216] Merge pull request #79309 from jtojnar/hugsie-pkgs
git bisect good f4f39fc8248ea89f50c08259154f48a7ceda9216
# bad: [8847d57763ec4bdb71264fc0f19b24901a345705] Merge staging-next into staging
git bisect bad 8847d57763ec4bdb71264fc0f19b24901a345705
# good: [8396961c9cc67d0a12c0bcf475de77d9a849fd7b] Merge pull request #79300 from jtojnar/default-wm-fix
git bisect good 8396961c9cc67d0a12c0bcf475de77d9a849fd7b
# good: [ed095a6965af671e8478a56446d77f4a4591521c] Merge pull request #74666 from r-ryantm/auto-update/sysstat
git bisect good ed095a6965af671e8478a56446d77f4a4591521c
# bad: [feaf32c35337562c26b48f2f8f6a7f16e5386eca] gmp: 6.1.2 -> 6.2.0
git bisect bad feaf32c35337562c26b48f2f8f6a7f16e5386eca
# bad: [c24fc44e1f1cd7fb4b4f25d174f9284b0d85a154] jfbview: fix build w/glibc-2.30
git bisect bad c24fc44e1f1cd7fb4b4f25d174f9284b0d85a154
# bad: [8e7bbb7d4f70957f1bb7ed049cb038236be58bf7] postfix: fix build w/glibc 2.30
git bisect bad 8e7bbb7d4f70957f1bb7ed049cb038236be58bf7
# good: [c17058226ae769e3666949564904fa71beb5ded6] libunistring: disable tests
git bisect good c17058226ae769e3666949564904fa71beb5ded6
# bad: [2d36eac7801824d5b6d7cc43958b9733e5901109] stdenv: rebuild aarch64 bootstrap files with gcc8
git bisect bad 2d36eac7801824d5b6d7cc43958b9733e5901109
# good: [01ce36f7883cd8fbbeeb3d023222ef031228f6bd] bzip2: fix aarch64 build
git bisect good 01ce36f7883cd8fbbeeb3d023222ef031228f6bd
# bad: [2476d6decabf1be63151dd94be15e87fad52fb0b] expect: fix aarch64 build
git bisect bad 2476d6decabf1be63151dd94be15e87fad52fb0b
# first bad commit: [2476d6decabf1be63151dd94be15e87fad52fb0b] expect: fix aarch64 build
```
