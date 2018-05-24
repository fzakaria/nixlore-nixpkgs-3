From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnscrypt-proxy module points at non-existing manpage
Date: Thu, 24 May 2018 13:36:17 +0000
Message-ID: <41021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41021
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`man configuration.nix` contains

```
services.dnscrypt-proxy.extraArgs
           Additional command-line arguments passed verbatim to the daemon. See dnscrypt-proxy(8) for details.

           Type: list of strings
```
, but there is no man page available. 

### Steps to reproduce
```
LC_ALL=C man 8  dnscrypt-proxy
No manual entry for dnscrypt-proxy in section 8
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.41, NixOS, 18.03.git.ee80654 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

CC: @rnhmjoj  (author of module)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41021
