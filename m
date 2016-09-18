From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X logs are discarded
Date: Sun, 18 Sep 2016 02:43:18 +0000
Message-ID: <18716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18716
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of @edolstra's commit d84741a4bfb6ed2531ec7154479c147d2c9a737c X is configured to log to `/dev/null`. Contrary to the claims in the commit message, `journalctl -u display-manager` does not contain any logs from X. It's not clear why this isn't working properly, since the Xorg(1) manpage supports the idea that `-verbose 3` should cause log output to show up on stderr.
### Steps to reproduce

Run `journalctl -u display-manager`, observe absence of X logs.
## Technical details
- System: 17.03.git.2b0eace (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre91207.2b0eace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18716
