From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb output unicode codes
Date: Mon, 28 Nov 2016 16:19:51 +0000
Message-ID: <20773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20773
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

run `lldb` and enter any key
```
$ lldb
(lldb) \U+0780A\U+0780A\U+0780A\U+0780A\U+0780A
```
### Steps to reproduce
$ nix-env -i lldb
$ lldb
<press any key>

## Technical details
lldb version 3.7.1

nixos-version
17.03pre95306.a24728f (Gorilla)

nix-env --version
nix-env (Nix) 1.11.4

nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion                /etc/nixos
"17.03pre95306.a24728f"

same issue here: http://superuser.com/questions/1098503/characters-turn-into-unicode-in-gnome-terminal-with-lldb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20773
