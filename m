From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decide on what version of MultiMC to use
Date: Wed, 13 Feb 2019 12:31:13 +0000
Message-ID: <55699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55699
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We currently use a pinned commit of MultiMC for Qt 5.11 compatibility (see #42387 and MultiMC/MultiMC5#2291). This is probably not the best option. The three options as I see them are:

* Wait for a stable release with Qt 5.11 compatibility. See MultiMC/MultiMC5#2536.
* Follow the MultiMC `stable` branch. I *believe*, but am not sure, that this is the `Beta` branch in the MultiMC auto-updater.
* Backport https://github.com/MultiMC/MultiMC5/commit/4d68c1b509cd289e9f02cbf258e69f2539349029 ourselves. **It is unclear whether the MultiMC license allows this, as it requires forks to have unrelated names.**


### Steps to reproduce
N/A


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results. (probably N/A, but better safe than sorry)
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.19, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(leo60228): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55699
