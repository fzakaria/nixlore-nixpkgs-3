From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: top-level/aliases.nix warning about alias use broken
Date: Fri, 14 Sep 2018 04:51:45 +0000
Message-ID: <46639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46639
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is a warning in `top-level/aliases.nix` that is supposed to error out if an alias is used inside all-packages.nix but it does not work currently.

### Steps to reproduce

Change 
`wine = winePackages.full;` to `wine = wineFull;`
run
`nix-env -f . -iA wine`
observe no error message.

Change `checkInPkgs` in aliases.nix to check "self" instead of "super" and observe the error message appears:

```
$ nix-env -f . -iA wine                                                                                                                                                                   
error: Alias wineFull is still in all-packages.nix  
```
I'm not sure the problem is directly with self or super here, because if I use super on [the work I've been doing on vimPlugins](https://github.com/NixOS/nixpkgs/pull/46638), it works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46639
