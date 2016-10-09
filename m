From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrading to NixOS 16.09 ssh does not start, because of wrong owner of /var/empty
Date: Sun, 09 Oct 2016 09:59:32 +0000
Message-ID: <19382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19382
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

First of all this is related to #18358 & #18365.

Somehow `/var/empty` was owned by user `nathan:users` before upgrading to NixOS 16.09 (coming from 16.03). This is of course the wrong owner, it should be `root:root`. 

Ssh and other services failed to start because of the wrong ownership.
### Steps to resolve

``` bash
chattr -i /var/empty
chown root:root
chattr +i /var/empty
```
### Todo

Add a chown step to #18365. 
## Technical details
- System: 16.09.695.45b2a6d (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "16.09.695.45b2a6d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19382
