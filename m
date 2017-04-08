From: "tripokey" <tripokey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kakoune connection breaks due changed TMPDIR inside nix-shell
Date: Sat, 08 Apr 2017 07:02:51 +0000
Message-ID: <24738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24738
X-GitHub-Login: tripokey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

kakoune fails to create new splits when run inside a nix-shell.

kakoune uses the TMPDIR environment variable when deciding where to create its session sockets and nix-shell changes TMPDIR rendering it unable to find the session socket to connect to after creating a new tmux split.

### Steps to reproduce
```
$ tmux
$ nix-shell -p hello
$ kak
```
While in kakoune type :new and press <CR>.

## Technical details

* System: 17.03.902.536d3cac2e (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.902.536d3cac2e"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24738
