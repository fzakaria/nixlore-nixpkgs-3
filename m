From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nox
Date: Mon, 28 Dec 2026 16:32:20 +0000
Message-ID: <607209.c8156987841@nixpkgs.nixlore.dev>
In-Reply-To: <607209@nixpkgs.nixlore.dev>
References: <607209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607209#issuecomment-8156987841
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the failure with `nix build .#nox` though I don't really understand why it's failing / what changed yet.

My first attempt at `git bisect` narrowed it down to the staging-next merge:

```
$ git bisect log
# bad: [237243f9ec85d7912548d6419127433a1f81afc8] luculent: use installFonts (#607438)
# good: [4365aeb21ac258ef204a20bb47ad3c797ffdca85] fcitx5-lotus: 7.1.0 -> 7.1.1 (#606413)
git bisect start '--first-parent' '237243f9ec85d7912548d6419127433a1f81afc8' '4365aeb21ac258ef204a20bb47ad3c797ffdca85'
# bad: [57ea0834a569c53f72ffb13f464f093d27966459] python3Packages.awkward: 2.15.1 -> 2.16.0 (#606968)
git bisect bad 57ea0834a569c53f72ffb13f464f093d27966459
# bad: [e3d31e77246c1a3b748ccf425c83b264d0f49cbc] python3Packages.ua-generator: 2.1.10 -> 2.1.11 (#606730)
git bisect bad e3d31e77246c1a3b748ccf425c83b264d0f49cbc
# bad: [e26c7b709ee74852ec0108e6186da3b9d95d1fe5] tex-fmt: 0.5.7 -> 0.6.0 (#605211)
git bisect bad e26c7b709ee74852ec0108e6186da3b9d95d1fe5
# good: [b85da7fb79fc4102c61caaa85b09cf859f65154d] odhcpd: 0-unstable-2026-12-06 -> 0-unstable-2026-12-20 (#606559)
git bisect good b85da7fb79fc4102c61caaa85b09cf859f65154d
# bad: [0e55ccce49d3f5fcb0ee86cb51fc335f6fae8bf1] halo: 2.27.4 -> 2.28.0 (#604206)
git bisect bad 0e55ccce49d3f5fcb0ee86cb51fc335f6fae8bf1
# bad: [0246c872ce390aecd29c5fde450eddec30de4368] sub-store: 2.44.51 -> 2.45.0 (#606768)
git bisect bad 0246c872ce390aecd29c5fde450eddec30de4368
# bad: [2f4da791d2262b5ad13a5d7dc64a2d7cecc7279b] rumdl: 0.4.2 -> 0.4.4 (#606729)
git bisect bad 2f4da791d2262b5ad13a5d7dc64a2d7cecc7279b
# bad: [6303457f2fb12eb269851596f8f82b0a5997de1d] staging-next 2026-12-12 (#601400)
git bisect bad 6303457f2fb12eb269851596f8f82b0a5997de1d
# good: [cbad8f115b9871f0bf1b5fa494726099056702eb] yggdrasil-ng: 0.3.2 -> 0.3.3 (#606767)
git bisect good cbad8f115b9871f0bf1b5fa494726099056702eb
# first 'bad' commit: [6303457f2fb12eb269851596f8f82b0a5997de1d] staging-next 2026-12-12 (#601400)
```
