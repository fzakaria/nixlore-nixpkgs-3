From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Fix naming conflict between Node and io.js packages
Date: Mon, 23 Feb 2015 10:41:38 +0000
Message-ID: <6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6531
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference "issue": https://github.com/NixOS/nixpkgs/pull/6513#issuecomment-75516885
- Added `prefix` and `binPrefix` parameters to `build-node-package`, defaulting to respectively `node-` and `bin-`. It's backward compatible for `nodePackages`.
- On `top-level`, `iojsPackages` set them to respectively `iojs-` and `iojs-bin-`. This is not consistent with `nodePackages`, since `bin-` would conflict; shouldn't binary Node packages be prefixed with `bin-node-` instead? This wouldn't be BC though.
- `node-packages.nix` will "proxy" the `prefix` and `binPrefix` to `build-node-package`, and defines the same default values. Any idea how to avoid repeating the default values here while stile making these parameters optional?
- About this line:
  
  ``` nix
  if bin == true then binPrefix else if bin == false then prefix else ""
  ```
  
  I just made the prefixes configurable, but I'm curious about the final `else`; I don't know if `bin` is supposed to be ever neither true nor false, but if this can happen, packages will still conflict… maybe this should be enough?
  
  ``` nix
  if bin == true then binPrefix else prefix
  ```

_PR not tested yet, I can try it only tonight but I already wanted to raise some questions about the implementation._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6531
base-commit: 6b71d166aa7d7cc303267a83c9b6f4ca1d234d40
