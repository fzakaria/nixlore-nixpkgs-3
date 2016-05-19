From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quvi doesn't work
Date: Thu, 19 May 2016 09:00:10 +0000
Message-ID: <15554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15554
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`quvi` installs but is unusable.
### Steps to reproduce

``` bash
$ nix-env -i quvi
$ quvi scan https://www.youtube.com/watch?v=guMLPr6eBLo
** (scan:31922): CRITICAL **: [_chk_script_ident] ...34pryqk0d-lua5.1-socket-3.0-rc1/share/lua/5.1/socket.lua:12: module 'socket.core' not found:
        no field package.preload['socket.core']
        no file '/nix/store/7n9w59034z4a72zns96634f34pryqk0d-lua5.1-socket-3.0-rc1/share/lua/5.1/socket/core.lua'
        no file '/nix/store/m4h7vds970wgsqn8h16f08cqnjm9hq0c-quvi-scripts-0.9.20131130/share/libquvi-scripts/0.9/common/socket/core.lua'
        no file '/usr/lib/lua/5.2/socket/core.so'
        no file '/usr/lib/lua/5.2/loadall.so'
        no file './socket/core.so'
        no file '/usr/lib/lua/5.2/socket.so'
        no file '/usr/lib/lua/5.2/loadall.so'
        no file './socket.so'
error: while initializing libquvi: Could not find any subtitle scripts in the path
```
## Technical details
- System: `16.03.759.b10f61b (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.03.759.b10f61b`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15554
