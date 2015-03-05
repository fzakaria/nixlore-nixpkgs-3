From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenvs for ccache, distcc, problem when using glib
Date: Thu, 05 Mar 2015 12:13:58 +0000
Message-ID: <6672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6672
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting this in config: `replaceStdenv = { pkgs }: pkgs.ccacheStdenv;`

If a package needs glib I get:

```
[joelmo@ray:~/Documents/nixpkgs]$ nix-shell ~/Documents/nixpkgs/ -A glib --show-trace
error: while evaluating ‘callPackageWith’ at "/home/joelmo/Documents/nixpkgs/lib/customisation.nix":104:35, called from "/home/joelmo/Documents/nixpkgs/pkg
s/top-level/all-packages.nix":5777:10:
while evaluating ‘makeOverridable’ at "/home/joelmo/Documents/nixpkgs/lib/customisation.nix":56:24, called from "/home/joelmo/Documents/nixpkgs/lib/customi
sation.nix":106:5:
while evaluating anonymous function at "/home/joelmo/Documents/nixpkgs/pkgs/development/libraries/glib/default.nix":1:1, called from "/home/joelmo/Document
s/nixpkgs/lib/customisation.nix":58:12:
assertion failed at "/home/joelmo/Documents/nixpkgs/pkgs/development/libraries/glib/default.nix":10:1

[joelmo@ray:~/Documents/nixpkgs]$ nixos-version  
15.05pre58357.a869c83 (Dingo)
```

That assert is: `assert !stdenv.isDarwin -> stdenv.cc.cc.isGNU or false;`

ccache uses the default compiler in stdenv so it should work, but I think the isGNU attribute isn't there when overriding cc, I don't know how to fix this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6672
