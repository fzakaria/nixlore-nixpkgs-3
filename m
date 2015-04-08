From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Attribute nodejs.interpreterName doesn't exist
Date: Wed, 08 Apr 2015 21:50:16 +0000
Message-ID: <7279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7279
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was just doing some testing with the git repo and noticed that the nodejs package uses the attribute `nodejs.interpreterName` three times. In `pkgs/development/web/nodejs/build-node-package.nix`, `nodejs/default.nix` and `iojs/default.nix`. It seems to be being used in the first file, and set based on the nodejs implementation in the `default.nix` files. Currently this causes nix commands to fail when using the whole package derivation, as this attr is not defined.

```
# nix-env -I nixpkgs=/root/nixpkgs/ -qaP --show-trace
error: attribute ‘interpreterName’ missing, at "/root/nixpkgs/pkgs/development/web/nodejs/build-node-package.nix":7:16
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7279
