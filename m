From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibcLocales should include `C.UTF-8`
Date: Wed, 20 Mar 2019 16:27:21 +0000
Message-ID: <57974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57974
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Support for C.UTF-8 was added to `glibc`, however, not to `glibcLocales`. Including `glibcLocales` as a `buildInput` or during run-time may break `LANG=C.UTF-8` as mentioned in https://github.com/NixOS/nixpkgs/issues/56347#issuecomment-473461579 and https://github.com/NixOS/nixpkgs/issues/57911.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57974
