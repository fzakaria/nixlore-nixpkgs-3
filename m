From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos-options: Handle submodules
Date: Sat, 20 Dec 2014 18:35:00 +0000
Message-ID: <5415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5415
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is made on top of the pull request #5405, it solve the issue https://github.com/NixOS/nixos/issues/192 .  So, before we had something like:

```
$ nixos-option systemd.services.rpcbind.enable
An error occurred while looking for attribute names.
true
$ nixos-option fileSystems./.fsType
error: attempt to call something which is not a function but a set, at (string):1:1
```

and now we have

```
$ nixos-option systemd.services.rpcbind.enable
Value:
true

Default:
true

[…]

$ nixos-option fileSystems./.fsType
Value:
"ext4"

Default:
"auto"

[…]
```

The way this branch is doing is by walking the option and the config at the same time to build accessors which are then inlined in the code which is given to the next calls of nix-instantiate.  These accessors are based on either the attribute name when this is a definition, or on the `(….type.getSubOptions "")`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5415
base-commit: b9331b010010bf631665e2ae00e5966c48026087
