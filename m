From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove fish's kbd dependency on darwin.
Date: Sat, 27 Feb 2016 05:27:31 +0000
Message-ID: <13498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13498
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend of mine reported this, but I don't own a darwin machine, so I'm not
able to fully test this. The previous version fails with the following error:
```
> nix-build '<nixpkgs>' -A fish --argstr system x86_64-darwin
error: Package ‘kbd-2.0.3’ in ‘/nix/store/vyy9k62iq5sknszk0xi58pd97p1jngk6-nixpkgs-16.03pre76763.be0abb3/nixpkgs/pkgs/os-specific/linux/kbd/default.nix:58’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
Now fish should either work or at least be one step closer on darwin. It is able
to evaluate the package, at least.

cc @ubsan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13498
base-commit: b3faef0d9328446cf819fa897116aff28c10a9f9
