From: "whs" <whs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-compute-engine add user with outdated bash
Date: Sun, 13 May 2018 10:27:01 +0000
Message-ID: <40428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40428
X-GitHub-Login: whs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As google-compute-engine package [substitute bash from bash package](https://github.com/NixOS/nixpkgs/blob/a2981671523416ad5c9a49de8c16ac8fccb2306b/pkgs/tools/virtualization/google-compute-engine/default.nix#L28:30), it will cause the [useradd](https://github.com/GoogleCloudPlatform/compute-image-packages/blob/80de6f802ca2e92627a81d77d9c89c7c5b54b85d/google_compute_engine/accounts/accounts_utils.py#L31) command to add user using the bash package available at build time.

Since this is a login shell for human users, I believe `/run/current-system/sw/bin/bash` would be a more sensible value.

For example, I've seen tab completion and prompt breaking in the current build.

### Steps to reproduce
1. Run image on Google Cloud
2. ssh in the machine
3. Observe that the shell is `\[\][root@test-nix:~]#\[\]` and tab completion does not work

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.40, NixOS, 18.09pre139886.183f56f2d62 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40428
