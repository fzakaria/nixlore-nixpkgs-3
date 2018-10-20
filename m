From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.isStorePath only works for strings, not paths
Date: Sat, 20 Oct 2018 11:39:17 +0000
Message-ID: <48743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48743
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to the `git log`, I believe this broke in 6da6accd303be776bb4e958da52046da86f9cb5c due to a change in how the input argument gets coerced (/cc @shlevy). The code was previously relying on the (confusing) fact that `toPath` returns a string, not a path.

### Steps to reproduce

On the current master and on commit 6da6accd303be776bb4e958da52046da86f9cb5c, only a string is considered a store path an actual path object isn't:

```
$ nix-instantiate --eval --expr '(import ./> {}).lib.isStorePath "/nix/store/fakedir"'
true
$ nix-instantiate --eval --expr '(import ./ {}).lib.isStorePath /nix/store/fakedir'
false
```

On the previous nixpkgs commit (74083c8cd71071739712213410a6733c98f0af33), it works as expected - both the path and a string return `true`:

```
$ nix-instantiate --eval --expr '(import ./ {}).lib.isStorePath /nix/store/fakedir'
true
$ nix-instantiate --eval --expr '(import ./ {}).lib.isStorePath "/nix/store/fakedir"'
true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48743
