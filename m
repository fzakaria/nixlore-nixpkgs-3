From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error message does not display option names correctly when path contains a "."
Date: Wed, 31 Jul 2019 14:15:39 +0000
Message-ID: <65659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65659
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When rebuilding nixos, we display an error message when an option is used but not defined. If the option has a part that contains ".", that part is concatinated with out quotes. This makes it look like there are two parts, when really there is one part that contains a period.

For example
If we show an error message for `security.acme.certs."example.com".webroot` we incorrectly display it as `security.acme.certs.example.com.webroot`

**To Reproduce**
Steps to reproduce the behavior:
1. Edit the nixos configuration. Add security.acme.certs."example.com".email = "example@email.com".
2. Make sure that security.acme.certs."example.com".webroot is not set (undefined).
3. Recompile nixos, `nixos-rebuild test`

This will result in the following error:
error: The option `security.acme.certs.example.com.webroot' is used but not defined.

**Expected behavior**
This should error with the following message:
error: The option `security.acme.certs."example.com".webroot' is used but not defined.


**Additional context**
It seems there was a commit to fix this in the past, 059a71a6119d0ef52948ec9e749c46bd1f9aa3d2, but this issue can be reproduced in the unstable channel.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.60, NixOS, 19.09pre186481.95233e1d390 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(tom): `""`
 - channels(root): `"nixos-19.09pre186481.95233e1d390, unstable-19.09pre182717.b58ada326aa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65659
