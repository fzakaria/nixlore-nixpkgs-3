From: "elspru" <elspru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Capability style package security via package users and groups
Date: Tue, 17 Apr 2018 01:35:41 +0000
Message-ID: <39033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39033
X-GitHub-Login: elspru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While Linux doesn't support capabilities, NixOS is one of the best candidates as a transitional OS. 
The Issue is that normal users and all apps have read and execute access to all items in the store,
this may allow people to use applications they shouldn't be using,
and take advantage of exploits which may be available in them.

### Steps to reproduce
ls -l /nix/store

shows that everyone has read access to everything in the store.

## Potential fix.

Can make a username and group for each package,
with the package-user being in groups of any run-time dependencies,
if they use setuid.
Then can disable read access to other in the store. 

The normal users would be in the groups of the apps/packages they are allowed to use.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39033
