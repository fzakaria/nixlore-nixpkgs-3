From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ktikz: init at 0.10
Date: Mon, 23 May 2016 18:42:01 +0000
Message-ID: <15647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15647
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am quite proud to introduce this changeset. This is a working qtikz with the required "preview" tex package.

To use it, you need a working texlive setup with tikz (obviously) and some more packages (pdftex, ...).
I have found the following texlive setup to work.

``` nix
with pkgs; texlive.combine {
  inherit (texlive) scheme-basic collection-pictures collection-latexrecommended pdftex;
  inherit auctex;
}
```

It is difficult to do better than this without hooks to propagate auctex in the user's combined texlive. This feature is discussed from time to time, but not yet implemented.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15647
base-commit: 21c897174a07a7b68d337b73da864535477f9224
