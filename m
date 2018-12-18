From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs overlays must be a list
Date: Tue, 18 Dec 2018 19:04:16 +0000
Message-ID: <52497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52497
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pkgs/top-level/stage.nix#L208](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/stage.nix#L208) will always fail if `overlays` is not a list but this fact is not made adequately clear in the documentation for how to define overlays in the `$HOME/.config/nixpkgs/overlays.nix` overlays file at [doc/overlays.xml#L96](https://github.com/NixOS/nixpkgs/blob/master/doc/overlays.xml#L96). As a result, 

a) perhaps [pkgs/top-level/impure.nix#L47](https://github.com/NixOS/nixpkgs/blob/8ac947a9768a6524c2e750a233e7f471d2b5dd7c/pkgs/top-level/impure.nix#L47) can be adjusted to to give a more meaningful error message if the result of importing the overlays file is not a list and/or

b) perhaps [doc/overlays.xml#L96](https://github.com/NixOS/nixpkgs/blob/master/doc/overlays.xml#L96) can be augmented with an example to demonstrate that the nixexpr written into the `$HOME/.config/nixpkgs/overlays.nix` file must evaluate to a list?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52497
