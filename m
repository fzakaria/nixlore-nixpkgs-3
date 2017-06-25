From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security-wrapper activation fails when stringAfter ["wrappers"] is used
Date: Sun, 25 Jun 2017 19:21:21 +0000
Message-ID: <26851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26851
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description / steps to reproduce

When running `nixos-install` with a configuration that contains following snippet:

```nix
{
  system.activationScripts.break-wrappers = lib.stringAfter [ "wrappers" ] "";
}
```

Then [`system.activationScripts.wrappers`](https://github.com/NixOS/nixpkgs/blob/9b948ea439ddbaa26740ce35543e7e35d2aa6d18/nixos/modules/security/wrappers/default.nix#L173-L226) fails with following log message:

```
mktemp: failed to create directory via template '/run/wrappers/wrappers.XXXXXXXXXX': No such file or directory
chmod: missing operand after 'a+rx'
Try 'chmod --help' for more information.
ln: failed to create symbolic link './bin': File exists
```

## Technical details

Nixpkgs version: 9b948ea439ddbaa26740ce35543e7e35d2aa6d18

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26851
