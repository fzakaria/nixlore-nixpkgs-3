From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-users-groups.pl fails if /var/lib/nixos/*-map malformed
Date: Fri, 23 Jun 2017 13:04:17 +0000
Message-ID: <26788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26788
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was missing users/groups that were in use by services I'd activated. It took considerable digging to uncover that the update-users-groups.pl script, part of system profile activation, was failing to update /etc/passwd, /etc/group.

### Steps to reproduce

as root:
1. `echo | tee /var/lib/nixos/uid-map | tee /var/lib/nixos/gid-map`
2. `/nix/var/nix/profiles/system/activate`

update-users-groups.pl should handle any exception in parsing these files and replace them with an empty map, I think? I've no idea how my /var/lib/nixos files got damage (they contained only whitespace).

## Technical details

* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.09.git.82dc4fa (Hummingbird)
* System: "17.09.git.82dc4fa671"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26788
