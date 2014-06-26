From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Upgrade "shadow" to 4.2.1
Date: Thu, 26 Jun 2014 18:17:49 +0000
Message-ID: <3100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3100
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes:
- Adding "newuidmap" and "newgidmap" setuid binaries
- Add nix code to manage `/etc/subuid` and `/etc/subgid` mappings in user-groups module

Those commands and files are useful for user namespaces (for example for running linux containers by non-root users)

Note: the module overwrites both `/etc/subuid` and `/etc/subgid` on rebuild. Hopefully imperative manipulation of the files is not needed because of:
1. Files were not supported in previous versions of nixos so unlikely anybody have them
2. There are no (established) tools to manipulate files in imperative way

The "shadow" 4.2.1 is used in archlinux since 2014-05-10. And ubuntu seems to use some patched version of 4.1.x that includes "newuidmap" and "newgidmap" commands.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3100
base-commit: b0769d8db1b25676765f93cea1de95365767d224
