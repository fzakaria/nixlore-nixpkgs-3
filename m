From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flask-Assets is broken because of new Jinja2
Date: Sat, 18 Feb 2017 20:40:16 +0000
Message-ID: <22965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22965
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pythonPackages.flask_assets` currently doesn't build because of [issue with new jinja2](https://github.com/miracle2k/flask-assets/issues/128). The problem is that it's not its direct dependency -rather it's propagated from Flask. So I need somehow to make a `flask_assets`-local `flask` package with an overridden dependency. This is difficult to do currently because of how packages are defined. My current plan is to add `flaskFun` the function to which one can pass `self` or just `jinja2`. Then we can define `flask` and Flask-Assets-local `flask` via this function. Not sure this is the best way; locally I've just reverted the upgrade now and will think how to tackle this later.

### Steps to reproduce

1. `nix-build -A pythonPackages.flask_assets`

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) a9584c9510771f96594b4461e9ea546a75bf59d4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22965
