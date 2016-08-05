From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-tmpfiles-setup failes on reiserfs (and probably other filesystems)
Date: Fri, 05 Aug 2016 17:11:09 +0000
Message-ID: <17544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17544
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a bug in systemd (https://github.com/systemd/systemd/issues/560) but the systemd maintainers have declined to fix it. It results in an incorrect system state (incorrect `/dev/null` permissions for one). Can we create a workaround for it in NixOS?
### Steps to reproduce

Mount root on a reiserfs partition (or any other partition that doesn't support ACLs). Watch `systemd-tmpfiles-setup` fail with the message: `ACL operation on "/var/log/journal" failed: Invalid argument`.
## Technical details
- System: 16.09.git.ad0a9f5 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1083.d745044"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17544
