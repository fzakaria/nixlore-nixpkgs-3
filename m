From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question(newbie): how do I set an environment variable in nix-shell for rust packages?
Date: Thu, 08 Mar 2018 17:34:10 +0000
Message-ID: <36542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36542
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I would like to develop rust in nix-shell. For `cargo build` to "just work" (following #35593) I have to add the following environment variables (as well as add `rustc cargo openssl` to the `crateOverrides`)
```
LIBRARY_PATH="${xorg.libX11}/lib:${xorg.libXtst}/lib"
PKG_CONFIG_PATH="${openssl}/lib/pkgconfig"
```
Unfortunately I cannot seem to figure out how to do this using the nixexpr. At the end of #35593 I had the following `default.nix`

    with import <nixpkgs> {};
    ((import ./novault.nix).novault {}).override {
      crateOverrides = defaultCrateOverrides // {
        novault = attrs: { buildInputs = [ xorg.libX11 xorg.libXtst ]; };
      };
    }

How do I add these environment variables? Thanks!

### Steps to reproduce
N/A

## Technical details
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36542
