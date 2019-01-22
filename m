From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In firefox-devedition-bin, no-auto-update policy doesn't appear
Date: Tue, 22 Jan 2019 19:06:40 +0000
Message-ID: <54477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54477
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/blob/4920f0c0adebf632345d90fe134e1cde265f21f5/pkgs/applications/networking/browsers/firefox-bin/default.nix#L184-L185 seems to set policies.json, which is needed in the latest firefox to prevent the update prompt. But the file doesn't appear in the filesystem, the policy doesn't appear in `about:policies` and the update prompt is shown on every launch.

### Steps to reproduce

```
jamie@machine:~$ nix-shell -p firefox-devedition-bin

[nix-shell:~]$ firefox about:policies
# prompt appears
# no policies listed

[nix-shell:~]$ ls /run/current-system/sw/lib/firefox-bin-64.0b5/distribution/policies.json
```

## Technical details

```
jamie@machine:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54477
