From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combine: use your own packages
Date: Mon, 15 Aug 2016 09:35:38 +0000
Message-ID: <17748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17748
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have several templates of my own, and while currently I keep them in `~/texmf`, I would like to use Nix to build my reports and therefore cannot use that folder. How can I include these packages with `texlive.combine`?

The function `texlive.combine` combines derivations. However, the derivation needs to be more than just the contents of a `texmf` tree. Each TL package has also a passthru attribute `pkgs` and a `tlType`.

It would be nice if there would be a function that could be used for defining your own packages, and that can then be used with `texlive.combine`.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17748
