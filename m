From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command-not-found database may provide useless suggestions
Date: Fri, 16 Jun 2017 19:02:55 +0000
Message-ID: <26661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26661
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
command-not-found suggests mariadb for rcmysql, which is indeed included in mariadb, but is a broken link (to /etc/init.d/mariadb iirc) and as such unhelpful.

This is clearly a bug in the mariadb package, but should it perhaps also be considered a bug in the command-not-found database builder?

### Steps to reproduce

Enable command-not-found and type rcmysql in the shell. Install mariadb as it suggests and type rcmysql again.


## Technical details
- System: 17.03.1313.d10fe64124 (Gorilla)
- Nix version: nix-env (Nix) 1.11.10
- Nixpkgs version: "17.03.1313.d10fe64124"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26661
