From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma display manager in configuration.nix crashes some applications
Date: Sun, 25 Jun 2017 11:16:50 +0000
Message-ID: <26837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26837
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I enable `plasma5` in my `configuration.nix`, cantata fails to start (segfaults after a few milliseconds), with an error related to the qsqlite driver.

### Steps to reproduce
Add the following line to `/etc/nixos/configuration.nix`:

``` nix
services.xserver.desktopManager.plasma5.enable = true;
```

Install cantata, and try to start it:

```bash
$ nix-env -iA nixos.cantata
$ cantata
```


## Technical details

* System:
NixOS: 17.03.1395.9b948ea439 (Gorilla)

* Nix version:
nix-env (Nix) 1.11.11

* Nixpkgs version:
17.03.1395.9b948ea439

* Sandboxing enabled:
false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26837
