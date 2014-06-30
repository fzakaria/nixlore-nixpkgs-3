From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell: `.hdevtools.sock' has an unsupported type
Date: Mon, 30 Jun 2014 22:05:33 +0000
Message-ID: <3148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3148
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a `.hdevtools.sock' file in your directory where you are performing a`nix-shell` causes it to error out - it's as if nix is trying to read the file for some reason:

```
$ nix-shell --pure --show-trace
error: while evaluating the attribute `src' of the derivation `binders-0.1.0.0' at /nix/store/d5mmq7vr88wpw53zp7akgrzk1xnzz272-nixpkgs-14.10pre45279.a278c3d/nixpkgs/pkgs/build-support/cabal/default.nix:70:13:
file `/Users/callumr/Dropbox/Programming/Haskell/binders/.hdevtools.sock' has an unsupported type
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3148
