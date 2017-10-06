From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overlays should not require default.nix
Date: Fri, 06 Oct 2017 14:21:33 +0000
Message-ID: <30159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30159
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been using overlays for a while but recently noticed edge cases:

```
❯ nix-prefetch-url -A wget.src
error: getting status of ‘/data/dermetfan/.dotfiles/.config/nixpkgs/overlays/default.nix’: No such file or directory
```

Hydra fails to evaluate my jobsets and gives an error about overlays not being found. Unfortunately I have no copy of the error at hand as my server recently died. 

If I place an empty `default.nix` (`self: super: {}`) the error changes, but probably only due to me using `nix-prefetch-url` incorrectly:
```
❯ nix-prefetch-url -A wget.src
error: the expression selected by the selection path ‘wget.src’ should be a set but is a function
```

The [manual](https://nixos.org/nixpkgs/manual/#sec-overlays-install) explains the layout of the overlays directory like this:

> - If the path is a directory, then we take the content of the directory, order it lexicographically, and attempt to interpret each as an overlay by:
>   - Importing the file, if it is a .nix file.
>   - Importing a top-level default.nix file, if it is a directory.

If I understand correctly that means `~/.config/nixpkgs/overlays/default.nix` should not be required.

## Technical details

* System: 18.03pre117013.aebdc892d6 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre117013.aebdc892d6
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30159
