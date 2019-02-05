From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam Runtime requires refreshing
Date: Tue, 05 Feb 2019 15:43:09 +0000
Message-ID: <55274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55274
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Steam Runtime has been updated by Valve recently. Last NixOS update caused a rebuild of the `steam-runtime` package, and as such, most downloads from http://repo.steampowered.com/steamrt/ return 404. The https://appradar.net mirror is still working, but it's outdated, and takes quite a while to download stuff.

### Steps to reproduce
Attempt to upgrade or download `steam`. The `steam-runtime` package depends on it, and will fail on most downloads.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.18, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre168279.3bd7a3b3b96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
results.

Since last time the issue was solved by @Synthetica9 , @Infinisil and @c0bw3b, I will mention them here just in case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55274
