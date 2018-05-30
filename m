From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS zsh configuration clobbers $PATH in /etc/profile by default
Date: Wed, 30 May 2018 22:33:52 +0000
Message-ID: <41290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41290
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
NixOS clobbers $PATH in /etc/profile by default.
```
export PATH="/etc/profiles/per-user/$USER/bin:$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
```

I don't think it makes sense for it to do this. The existing value of $PATH should appear in this statement somewhere.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.44, NixOS, 18.03.132535.2ee48415afc (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132535.2ee48415afc"`
 - channels(imalison): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41290
