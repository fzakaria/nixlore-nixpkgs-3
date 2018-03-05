From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document what callPackage does and its preconditions
Date: Mon, 05 Mar 2018 21:15:28 +0000
Message-ID: <36354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36354
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just lost some time on a misunderstanding about `callPackage`.

I changed from `x = callPackage ./myfile.nix {}` with `myfile.nix` just a `mkDerivation` as top-level expression, to `x = (callPackage ./mfile.nix {}).val` and changing `myfile.nix` to contain `{ val = mkDerivation ... }`.

When I did that all my stuff broke.

So it looks like `callPackage` expects not only its inputs of a certain form, but also its _outputs_. I couldn't find this explained anywhere.

The docs about `callPackage` ([which are surprisingly here in the nix manual](https://nixos.org/nix/manual/#note), and not in the nixpkgs manual where I would expect them), say

> Nixpkgs has a convenience function `callPackage` that imports and calls a function, filling in any missing arguments by passing the corresponding attribute from the Nixpkgs set

which sugggests `callPackage` is just a convenient wrapper that fills in arguments to the given expression file, and that otherwise it would return the same values as if I called that expression manually.

So I think we should document that `callPackage` does more than only input filling and has expectations about the expression returned by the file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36354
