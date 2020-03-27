From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pelican tests fail
Date: Fri, 27 Mar 2020 17:28:00 +0000
Message-ID: <83513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83513
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `pelican` fails due to two broken tests on `master` and the `20.03` channel.

**To Reproduce**
Steps to reproduce the behavior:
```
> nix run -f channel:nixos-unstable python3Packages.pelican -L
(...)
ython3.7-pelican> test_custom_pagination_pattern (pelican.tests.test_paginator.TestPage) ... ok
python3.7-pelican> test_save_as_preservation (pelican.tests.test_paginator.TestPage) ... ok
python3.7-pelican> test_basic_generation_works (pelican.tests.test_pelican.TestPelican) ... FAIL
python3.7-pelican> test_custom_generation_works (pelican.tests.test_pelican.TestPelican) ... FAIL
python3.7-pelican> test_cyclic_intersite_links_no_warnings (pelican.tests.test_pelican.TestPelican) ... ok
python3.7-pelican> Test that a warning is issued if MD_EXTENSIONS is used ... ok
(...)
python3.7-pelican> Ran 251 tests in 6.438s
python3.7-pelican> FAILED (SKIP=19, failures=2)
builder for '/nix/store/qjf1b71v9iy12jgv3qcfhlgrchvf9pcy-python3.7-pelican-4.2.0.drv' failed with exit code 1; last 10 log lines:
  pelican.generators: INFO: Copying /build/source/samples/content/extra/robots.txt to robots.txt
  pelican.utils: INFO: Copying /build/source/samples/content/pictures/Fat_Cat.jpg to /build/pelicantests.fanq_r16/pictures/Fat_Cat.jpg
  pelican.generators: INFO: Copying /build/source/samples/content/pictures/Fat_Cat.jpg to pictures/Fat_Cat.jpg
  pelican.utils: INFO: Copying /build/source/samples/content/pictures/Sushi_Macro.jpg to /build/pelicantests.fanq_r16/pictures/Sushi_Macro.jpg
  --------------------- >> end captured logging << ---------------------

  ----------------------------------------------------------------------
  Ran 251 tests in 6.438s

  FAILED (SKIP=19, failures=2)
[0 built (1 failed)]
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.16, NixOS, 19.09.2260.3b9b10e49be (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nur, home-manager-19.09, lorri, mozilla-overlay, nixos-19.09.2260.3b9b10e49be, nixos-hardware, nixos-unstable-20.09pre217261.a2e06fc3423, nixpkgs-19.09.2260.3b9b10e49be"`
 - channels(addy): `"home-manager-19.09, lorri, mozilla-overlay, nixos-19.09.2284.bf7c0f0461e, nixos-hardware, nixos-unstable-20.09pre217537.d96bd3394b7, nixpkgs-19.09.2284.bf7c0f0461e, nur"`
 - nixpkgs: `/home/addy/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python3Packages.pelican
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83513
