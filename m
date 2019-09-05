From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ammonite "exec" format issue on fish
Date: Thu, 05 Sep 2019 16:16:04 +0000
Message-ID: <68151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68151
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The ammonite package is broken if a user sets their shell to `fish`.

**To Reproduce**
1. Set the user shell to `fish`

```nix
    users.fabian = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      shell = pkgs.fish;
    };
```
2. Install the `ammonite` package (`nix-env -iA nixos.ammonite`
3. Try to run the `amm` executable.

One will get the following error:

```text
Failed to execute process '/home/fabian/.nix-profile/bin/amm'. Reason:
exec: Exec format error
The file '/home/fabian/.nix-profile/bin/amm' is marked as an executable but could not be run by the operating system.
```

However,

```bash
bash
amm
```

works.

**Expected behavior**
Ammonite loads a REPL

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.11, NixOS, 19.03.173426.541d9cce8af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173426.541d9cce8af"`
 - channels(fabian): `"nixos-unstable-19.09pre191505.7d5375ebf4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: ammonite
```

Maintainer: /cc @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68151
