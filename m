From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Names of Language Specific Packages (such as nodePackages)
Date: Wed, 25 Oct 2017 07:29:08 +0000
Message-ID: <30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30785
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that packages that are part of languages like nodePackages are not searchable/discoverable using the standard search.

Like there's no way to find `js-beautify` on https://nixos.org/nixos/packages.html

But it's not only a website problem.

These packages doesn't seem installable without a direct attribute path: `nix-env -iA 'pkgs.nodePackages.js-beautify'`.

The only way to find out about these packages is to search through the nixpkgs codebase. This is not very user friendly.

Another issue is that when you delete them, a name is actually assigned to them. In the case of `js-beautify` it is given a name of: `node-js-beautify`. You can find this out by doing `nix-env -q --installed`.

This allows the package to be uninstalled by name `nix-env -e node-js-beautify`. But if we can auto-assign names for uninstalling, couldn't we also auto-assign namespaced names for installation? Is the problem of name collision different when installing vs uninstalling?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30785
