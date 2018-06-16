From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicates in NIX_LDFLAGS on Darwin
Date: Sat, 16 Jun 2018 17:57:09 +0000
Message-ID: <42107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42107
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tried finding the root of the issue but no luck yet. Currently we have duplicates in NIX_LDFLAGS:

```
$ nix-shell . -A hello --run 'echo $NIX_LDFLAGS'
-L/nix/store/j9wm8cmpszcyfcl8lsbn0j3zw1cxjx09-libc++-5.0.2/lib -L/nix/store/j9wm8cmpszcyfcl8lsbn0j3zw1cxjx09-libc++-5.0.2/lib
```

Not sure where these are coming from but it is probably the bintools-wrapper stuff. Probably causing #42093.

/cc @lnl7 @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42107
