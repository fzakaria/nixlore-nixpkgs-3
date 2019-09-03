From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Tue, 03 Sep 2019 01:16:38 +0000
Message-ID: <67934.c527268487@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-527268487
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into an issue that requires some investigation. It looks like `cargo vendor` fails when trying to build the `ducc` dependency.

```
Vendoring ducc v0.1.0 (https://github.com/SkylerLipthay/ducc?rev=558a0ec83cbb8aff57043cfafdb3d728cd509211#558a0ec8) (/build/source/cargo-home.waU/git/checkouts/ducc-19f01d0c414a7f8f/558a0ec/ducc) to /nix/store/1zb7yxnqjn8rn02qhd7mfh5kbl70w16j-texlab-1.5.0-vendor/ducc
error: failed to sync

Caused by:
  failed to copy over vendored sources for: ducc v0.1.0 (https://github.com/SkylerLipthay/ducc?rev=558a0ec83cbb8aff57043cfafdb3d728cd509211#558a0ec8)

Caused by:
  failed to copy `/build/source/cargo-home.waU/git/checkouts/ducc-19f01d0c414a7f8f/558a0ec/ducc/LICENSE` to `/nix/store/1zb7yxnqjn8rn02qhd7mfh5kbl70w16j-texlab-1.5.0-vendor/ducc/LICENSE`

Caused by:
  Too many levels of symbolic links (os error 40)
```
I have pushed my progress so far to: https://github.com/MetaDark/nixpkgs/blob/texlab/pkgs/development/tools/misc/texlab/default.nix
