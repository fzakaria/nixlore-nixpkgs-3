From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security-wrappers: default owner/group
Date: Sun, 26 Feb 2017 15:19:20 +0000
Message-ID: <23217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23217
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While creating a submodule definition for `security.wrappers` I noticed some strange behaviour with the owner/group of setuid wrappers. Depending on what attributes are defined, regardless if they have a default value the owner and group will change it's default to nobody:nogroup.

Is this expected, if not what should it be?

### Examples

```
  security.wrappers.foo = { ... };                            # u+s,g-s,u+rx,g+x,o+x root:root
  security.wrappers.foo = { setuid = true; };                 # u+s,g-s,u+rx,g+x,o+x nobody:nogroup (default)
  security.wrappers.foo = { setgid = true; };                 # u+s,g+s,u+rx,g+x,o+x root:root
  security.wrappers.foo = { permissions = "u+rx,g+x,o+x"; };  # u+rx,g+x,o+x nobody:nobody (default)
  security.wrappers.foo = { permissions = "u+rx,g-x,o-x"; };  # u+rx,g-x,o-x nobody:nobody
```

## Technical details

* System: (NixOS: 16.09)
* Nix version: (1.11.7)
* Nixpkgs version: (17.03pre-git)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23217
