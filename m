From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unwrapped GCC is propagated to user environments
Date: Sun, 08 Jan 2017 13:03:44 +0000
Message-ID: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Our CC wrapper doesn't wrap all the binaries that GCC provides -- namely prefixed with architecture `x86_64-unknown-gnu-gcc` and variations. Because unwrapped GCC is propagated to user environments from the wrapper it ends up in the path (for example in FHS environments). One example of problem that it causes is that OpenWrt picks it up and fails to compile.

`wrapCC` needs to detect and wrap those.

### Steps to reproduce

1. `buildEnv { paths = [ gcc ]; }` (you can also add it to `environment.systemPackages` or `buildFHSUserEnv`);
2. Try to compile something with `x86_64-unknown-gnu-gcc` (prefix may vary).

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 59dbcefaa74b940f9b7490c034dc4ff885fa2627

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21751
