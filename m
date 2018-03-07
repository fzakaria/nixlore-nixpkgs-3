From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: nix-build from carnix is not creating binary
Date: Wed, 07 Mar 2018 16:11:43 +0000
Message-ID: <35593.c371190300@nixpkgs.nixlore.dev>
In-Reply-To: <35593@nixpkgs.nixlore.dev>
References: <35593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35593#issuecomment-371190300
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone curious, the solution was [in the nix rust guide](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.md)
```
$ carnix -o novault.nix --src ./. Cargo.lock --standalone
$ vim default.nix  # write the following in default.nix

    with import <nixpkgs> {};
    ((import ./novault.nix).novault {}).override {
      crateOverrides = defaultCrateOverrides // {
        novault = attrs: { buildInputs = [ xorg.libX11 xorg.libXtst ]; };
      };
    }

$ nix-build
```
The crate now builds -- magic!
