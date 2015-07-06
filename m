From: "spl" <spl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs broken?
Date: Mon, 06 Jul 2015 12:45:12 +0000
Message-ID: <8663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8663
X-GitHub-Login: spl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried and failed to build ghcjs on Mac OS X and Linux at several points over the last few weeks. During this time, I noticed fbe153989ccd8ba4955e16bd44e2ffcc9a9710cc which marked the package broken and af21595ecaf0003496933b46beb9c841d828ca4e which claimed to fix it. There was additional work in 942f5070107213a884e2fe9cb987abd07df15aad to upgrade it. Yet I'm still seeing the same issue noted in fbe153989ccd8ba4955e16bd44e2ffcc9a9710cc when I've tried to build it:
```
Configuring ghcjs-0.1.0...
Setup: At least the following dependencies are missing:
aeson >=0.7 && <0.9, syb ==0.4.*, text-binary ==0.1.*
builder for ‘/nix/store/b234ajazd7v2qdl6scxzpipf5l5251c9-ghcjs-0.1.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/j17bjr4i4fs4661x8495ddj8kxang5g6-ghcjs-0.1.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/j17bjr4i4fs4661x8495ddj8kxang5g6-ghcjs-0.1.0.drv’ failed
```
The above is with a fresh install of Nix 1.9 and a fresh checkout of nixpkgs (HEAD was 4b836fb680116ad5fa85ea2bb43ffeff3be4ec53).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8663
