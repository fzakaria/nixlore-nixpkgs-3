From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-manager: uses hardcoded path to ping
Date: Mon, 21 Mar 2016 14:04:52 +0000
Message-ID: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Mar 21 21:54:33 margot NetworkManager[756]: <warn>  (enp8s0): ping: could not spawn /usr/bin/ping: Failed to execute child process "/usr/bin/ping" (No such file or directory)
```
- System: 16.09pre78848.9549257 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre78848.9549257
## Describe your issue here

network-manager tries to call ping via an absolute path and fails.
### Expected result

nm should be using the proper path in /nix/store
### Actual result

It tries `/usr/bin/ping` and fails.
### Steps to reproduce

Install network-manager and reboot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14103
