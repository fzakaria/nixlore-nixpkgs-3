From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i965: Failed to submit batchbuffer: Input/output error
Date: Sun, 03 Jun 2018 20:15:31 +0000
Message-ID: <41428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41428
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Both `mpv` and `electrum` fail to start with the error `i965: Failed to submit batchbuffer: Input/output error`.

### Fix

I don't know how to make this fix permanent and in a way that fixes not only `mpv` and `electrum`, but all the programs which may be affected.

However, the problem can be resolved by setting the environment variable `export LIBGL_ALWAYS_SOFTWARE=1`.

## Technical details

```
~ » nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                   
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.03.132561.03ba84eb565 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(andrew): `"nixos-18.03.132561.03ba84eb565"`
 - channels(root): `"nixos-18.03.132561.03ba84eb565"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41428
