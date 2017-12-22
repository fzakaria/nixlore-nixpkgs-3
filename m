From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/boot: tmpOnTmpfs -> tmpfsOnTmp
Date: Fri, 22 Dec 2017 23:45:13 +0000
Message-ID: <32990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32990
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-238195977

I also think that would be a better name.

###### Things done

Ran `nixos-rebuild -I nixpkgs=... switch` to make sure that I would get a warning when `boot.tmpOnTmpfs` is used:

```
trace: warning: The option `boot.tmpOnTmpfs' defined in `/etc/nixos/configuration.nix' has been renamed to `boot.tmpfsOnTmp'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32990
base-commit: 857a71cbc51017ad660316f860a6fccf1a700c67
