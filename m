From: "andrewrynhard" <andrewrynhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustc not supported on OS X?
Date: Sat, 07 Nov 2015 14:55:16 +0000
Message-ID: <10864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10864
X-GitHub-Login: andrewrynhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following `default.nix`
```
with import <nixpkgs> {}; {
  rustNightlyEnv = stdenv.mkDerivation {
        name = "rust-nightly-env";

    shellHook = ''
      export PS1="rust-nightly-env > "
    '';

        buildInputs = [
      rustc
      cargo
    ];
  };
}
```
and when invoking `nix-shell .` I get
```
nix-shell .
error: Package ‘rustc-1.3.0’ in ‘/nix/store/vgzx25pwvfagwzadszixah6a7nwy5p0w-nixpkgs-16.03pre71191.a946805/nixpkgs/pkgs/development/compilers/rustc/generic.nix:62’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```
Is this a bug? How can I get rustc to work on OS X?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10864
