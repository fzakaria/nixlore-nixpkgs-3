From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: diagrams-builder pgf backend
Date: Fri, 14 Sep 2018 20:43:10 +0000
Message-ID: <46672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46672
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The diagrams-builder Haskell package (and the regular executable) don't include the pgf backend for some reason. What's needed is to add the `-fpgf` configure flag, add `diagrams-pgf` to `executableHaskellDepends`, and add `pgf` to the list of backends in the `diagrams-builder` package. I'm happy to make that pull request, but is there a reason this isn't default?

Also, if it's not default, is there an easy way to do it post-facto? When I try to modify the haskell `diagrams-builder` package with `diagrams-builder.overrideAttrs { ... }` it complains that `executableHaskellDepends` isn't an existing attribute.


### Steps to reproduce
Try to use `diagrams-builder-pgf` after installing the `diagrams-builder` package.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-19.03pre152504.56b9f6fc8e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46672
