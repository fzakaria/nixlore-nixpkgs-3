From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Run tests when hostPlatform.system == buildPlatform.system
Date: Mon, 13 May 2019 01:17:10 +0000
Message-ID: <61414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61414
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now, we run tests only when ```hostPlatform == buildPlatform```:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L96-L97

This is a little too strict of a condition. We should be able to run tests when the CPU and Kernel match. This impacts things like pkgsStatic where we aren't running tests at all. So, I would like to change the condition to:

```
stdenv.hostPlatform.system == stdenv.buildPlatform.system
```

to allow some differences.

/cc @Ericson2314 

Somewhat related to this, it would be nice to build pkgsStatic in ```release-cross.nix```, or perhaps just build some cross jobs statically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61414
