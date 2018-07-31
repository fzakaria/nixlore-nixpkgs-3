From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv segfaults when I try to take a screenshot
Date: Tue, 31 Jul 2018 08:13:52 +0000
Message-ID: <44256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44256
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While mpv is playing a video, you can press 's' to take a screenshot of that video. On NixOS, this causes mpv to segfault.

### Steps to reproduce

1. Install mpv: `nix-env -iA nixos.mpv`
2. Play a video in mpv
3. Press 's' (or whatever key you have bound to screenshot)
4. mpv will crash and no screenshot will be saved

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.03.132915.d6c6c7fcec6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(matthew): `"nixos-18.03.132921.6115f477703"`
 - channels(root): `"nixos-18.03.132915.d6c6c7fcec6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44256
