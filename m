From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: Don't use NIX_BUILD_HOOK from caller's environment
Date: Wed, 30 Sep 2015 20:08:48 +0000
Message-ID: <10160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10160
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If nixos-install is run on a machine with `nix.distributedBuilds = true`
the installation will fail at some point like this:
```
Died at /nix/store/4frhrl31cl7iahlz6vyvysy5dmr6xnh3-nix-1.10/libexec/nix/build-remote.pl line 115, <STDIN> line 1.
```
This is due to `nix.distributedBuilds` setting
`NIX_BUILD_HOOK=/nix/store/.../build-remote.pl` in the global environment,
which then gets confused in the minimal chroot created by nixos-install.

To avoid these kinds of issues with build hooks, just disable them in
the chroot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10160
base-commit: aca373c6b21afee58f436a25513957d360c60243
