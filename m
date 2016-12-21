From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: An "import without angle brackets" mode
Date: Wed, 21 Dec 2016 15:59:40 +0000
Message-ID: <21338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21338
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My general sense is that it's pretty rare (and error-prone) to use angle-brackets (outside of primitive fetchurl perhaps) except at the "entry point" of a Nix expression. We have an unofficial guideline that nobody should use angle brackets in nixpkgs, but why not make it into a hard requirement?

I'm thinking that all the nix evaluation machinery should default to disallowing most angle brackets except at the file being explicitly evaluated.

So for example, I might write
```nix
{ pkgs ? import <nixpkgs> }:

{
  foo = pkgs.stdenv.mkDerivation {
    name = "foo";
  };
}
```
And run it with `nix-build myentry.nix -A foo`. That `<nixpkgs>` is allowed because it's in the top-level myentry.nix file, but if anything inside it uses other angle brackets, that would fail loudly unless I pass in `--allow-nested-angle-brackets` or something like that.

Is this too restrictive? Are there valid uses for that "invisible global state" that I'm missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21338
