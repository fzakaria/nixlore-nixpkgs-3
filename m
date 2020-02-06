From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fwupd: split daemon again
Date: Thu, 06 Feb 2020 18:15:36 +0000
Message-ID: <79371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [1.3.5](https://github.com/NixOS/nixpkgs/pull/79309), fwupdprivate library was made into a shared fwupdplugin library. This library is considered semi-private and is used by fwupd daemon and fwupd plug-ins and now possibly third party plug-ins.

The fwupdplugin library refers to the plug-in directory in fwupd.out causing a dependency cycle. For that reason we need to move it to out.

- [x] `tests.fwupd` succeeded.
- [x] Rebuilt system with this.
    - [x] Daemon starts
        - [x] no weird journal entries
    - [x] `fwupdmgr get-devices` prints devices

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79371
base-commit: 5e0b85b91244831467b6b337ac57144a7e5f70b9
