From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 18.09 incompatible with existing gid of user kvm
Date: Sat, 27 Oct 2018 13:06:10 +0000
Message-ID: <49257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49257
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I had defined a gid for user kvm. 18.09 likely introduces its own kvm user, which is incompatible and configuration fails as a result.  

### Steps to reproduce
Define in users.extraGroups a user `kvm with gid = 2000;` and  do `nixos-rebuild build`

This is a bug, because it is not in the release notes.

## Technical details

Not relevant (tried to switch to the nixos-18.09 release channel) from a 18.03 machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49257
