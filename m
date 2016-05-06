From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: policycoreutils: need to fix path to pkexec in system-config-selinux
Date: Fri, 06 May 2016 14:16:54 +0000
Message-ID: <15271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15271
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

system-config-selinux has corrected paths for bash and the final python script to be invoked but has an uncorrected "/usr/bin/pkexec" in it.

I think this is a red herring in terms of what I'm actually working on, but I figured I should report it anyway.
If anyone ever wants to be able to build an selinux enabled NixOS system with a graphical desktop it would probably nice to have this be fixed.

Priority: low
### Steps to reproduce
- Install policycoreutils
- attempt to invoke system-config-selinux
## Technical details
- System: NixOS netboot media built on from nixpkgs master 
- Nix version: 1.11.2 
- Nixpkgs version: master branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15271
