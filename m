From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combine: Allow specification of dependencies
Date: Mon, 04 Mar 2019 20:01:12 +0000
Message-ID: <56840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56840
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It is possible to install a custom subset of the texlive distribution using `texlive.combine`. But currently dependencies between LaTeX classes don't seem to be taken into account.

I particularly ran into it with `biblatex`, which also needs `logreq` as its dependency. But the latter class wasn't installed, causing my LaTeX document builds to fail. I had to mention `logreq` explicitly as an argument to `texlive.combin` (see example below).

After seeing that no texlive class in `pkgs/tools/typesetting/tex/texlive/pkgs.nix` specifies any dependencies I suspect that dependency resolution is currently not supported by `texlive.combine`.

### Steps to reproduce

1. Add the following to your environment (in my case using home-manager):
  ```nix
  (texlive.combine {
    inherit (texlive)
    scheme-medium
    biblatex;
  })
  ```
2. Try compiling a LaTeX document using the biblatex class (if needed I can create a minimal sample document). You get an error message about `logreq.sty` not being found.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.26, NixOS, 18.09.2274.dc4823f6032 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2274.dc4823f6032, nixos-unstable-19.09pre170705.1233c8d9e9b"`
 - channels(user): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56840
