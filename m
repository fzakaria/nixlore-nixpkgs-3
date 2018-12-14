From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm-format fails to install alongside elm (darwin)
Date: Fri, 14 Dec 2018 21:56:22 +0000
Message-ID: <52118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52118
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure whether this is darwin-specific. I cannot install `elm` next to `elm-format`, because both want link `/libHStransformers-compat-0.6.2-DR0vsQLKu2k3Tes0C8KQG1-ghc8.2.2.dylib`.

It seems wrong for either of the packages to link shared libraries. I suspect this is because e.g. `elm-format.nix` sets `isLibrary: true`. I'd be happy to submit a patch to change this, but there seems to be a stack of scripts that's meant to generate this that's too deep for me.

### Steps to reproduce

    nix-env -iA nixpkgs.elmPackages.elm
    nix-env -iA nixpkgs.elmPackages.elm-format

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(rob): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/Users/rob/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52118
