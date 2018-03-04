From: "mfiano" <mfiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment.shellAliases not honored for `ls`
Date: Sun, 04 Mar 2018 07:03:14 +0000
Message-ID: <36282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36282
X-GitHub-Login: mfiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Defining a shell alias using `config.environment.shellAliases` for the `ls` command is not honored, due to this being defined afterwards: https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/programs/shell.nix#L17-L21

### Steps to reproduce

Try overriding `config.environment.shellAliases = { ls = "..." };`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.84, NixOS, 18.03pre130151.268d99b1fe4 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre130151.268d99b1fe4"`
 - channels(mfiano): `"nixos-17.09-17.09.3101.fd1d76bb1a8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36282
