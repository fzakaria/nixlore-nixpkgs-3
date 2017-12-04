From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atom-1.22.0: `apm publish` doesn't work
Date: Mon, 04 Dec 2017 01:11:44 +0000
Message-ID: <32297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32297
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Atom's `apm publish` stores credentials using [`keytar`](https://www.npmjs.com/package/keytar) package, which depends on `libsecret`. `libsecret` is apparently out of scope for `apm` in Nix though.

### Steps to reproduce

Install Atom (`nix-env -i atom`), then try to publish any package. Depending on version, different errors will be reported, but ultimately it will fail.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.11-gentoo, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `""`
 - channels(livid): `"nixpkgs-18.03pre121853.e53ebf3a31e"`
 - nixpkgs: `/home/livid/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32297
