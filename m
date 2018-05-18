From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cjdns: fix service for i686
Date: Fri, 18 May 2018 20:29:05 +0000
Message-ID: <40740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40740
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#40257. Failing test pointed to a bug in the systemd service: It failed to start because of the systemd unit option `MemoryDenyWriteExecute = true`, which doesn't seem to work on i686.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40740
base-commit: d33322d449502a5e200f876478ae44dcd049eedd
