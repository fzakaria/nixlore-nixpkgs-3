From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Application no longer in PATH, worked previously though?
Date: Sun, 23 Dec 2018 17:06:13 +0000
Message-ID: <52731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52731
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

command not found but it worked previously?

### Steps to reproduce
Addition of `sox` to `environment.systemPackages`.

```
sox
zsh: command not found: sox
```

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.03.133381.a18112a7e8f (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(chris): `"unstable-19.03pre161545.7c73f53d836"`
 - channels(root): `"nixos-18.03.133381.a18112a7e8f, unstable-19.03pre161545.7c73f53d836"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```
echo $PATH
/home/chris/.local/bin/:/home/chris/bin:/run/wrappers/bin:/etc/profiles/per-user/chris/bin:/home/chris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```

```
nix-store --query --requisites /run/current-system | rg sox              
/nix/store/c22asc0mi514idn5g66bgnzl9krd6wjf-soxr-0.1.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52731
