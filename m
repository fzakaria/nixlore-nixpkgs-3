From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install Firefox 57 on i686-linux
Date: Sun, 26 Nov 2017 12:42:04 +0000
Message-ID: <32074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32074
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-vendor` does not provide binary files for `i686-linux`[1], with no option to build from source. This ultimately means `firefox-57.0` cannot be installed.

[1] https://github.com/NixOS/nixpkgs/commit/5f8cf0048ea089fa73d17512fc4f9f0f0644e225

Full output from `nix-env -iA nixpkgs.firefox --show-trace`:
```
replacing old ‘firefox-56.0.2’
installing ‘firefox-57.0’
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘firefox-57.0’ at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘firefox-unwrapped-57.0’ at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘cargoDeps’ of the derivation ‘cargo-0.22.0’ at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘cargo-0.22.0-vendor’ at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘src’ of the derivation ‘cargo-vendor-0.1.12’ at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating anonymous function at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/build-support/fetchurl/default.nix:38:1, called from /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/build-support/rust/cargo-vendor.nix:22:9:
attribute ‘i686-linux’ missing, at /nix/store/flkklvjlx5gc6knmj7mkkzwvx67ddl07-nixpkgs-18.03pre121255.45a85eaceb/nixpkgs/pkgs/build-support/rust/cargo-vendor.nix:17:14
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32074
