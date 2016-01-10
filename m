From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python35Packages.acd_cli not installable
Date: Sun, 10 Jan 2016 07:35:02 +0000
Message-ID: <12294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12294
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python35Packages.acd_cli` in my `configuration.nix` fails with:

``` bash
# nixos-rebuild switch
building Nix...
building the system configuration...
error: SQLAlchemy-0.7.10 not supported for interpreter python3.5m
(use ‘--show-trace’ to show detailed location information)
```

updating this to sqlalchemy8 or sqlalchemy9 in the [propagatedBuildInputs](https://github.com/NixOS/nixpkgs/blob/7c2845128749d1f4a4bf5644695e876193c5932b/pkgs/top-level/python-packages.nix#L236) works.

Leaving it up to the maintainers on what to use.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12294
