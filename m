From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: not all gitea options can be customized
Date: Mon, 14 Oct 2019 11:30:06 +0000
Message-ID: <71116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71116
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If you provide gitea options (`services.gitea.extraConfig`) which have the same INI section as one already provided by the package, `gitea` will start in the install wizard instead of booting properly.

**To Reproduce**
Steps to reproduce the behavior:
1. set `services.gitea.extraConfig` to

       [server]
       LANDING_PATH = explore

2. apply the configuration
3. gitea starts up and redirects to /install

**Expected behavior**
I expected to be able to change arbitrary config parameters using `extraConfig`. With this bug in place, I can't…

- enable SSH
- enable LFS
- change the landing path
- change security settings

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.789.7952807791d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.gitea
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71116
