From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stuck trying to add a binary cache
Date: Fri, 05 Jul 2019 22:20:27 +0000
Message-ID: <64359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64359
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This may be user error...

I followed the instructions in the wiki to install the armv6l sd-card image and run it on a raspberry pi zerow. However, I seem to be in a catch-22 situation with respect to binary caches:
1. I want to add `http://nixos-arm.dezgeg.me/channel` as a binary cache.
2. `/etc/nix/nix.conf` is a symlink to a file in the nix store: to change its contents, I need to edit `/etc/nixos/configuration.nix` and run `nixos-rebuild switch`.
3. If I run `nixos-rebuild switch` without an armv6l binary cache configured, it tries to rebuild the world, which simply isn't practical on such a feeble processor.
4. I try to use `--option binary-caches "http://nixos-arm.dezgeg.me/channel"` to specify the binary cache: It fails because the 
5. As far as I can tell, there's no way to specify `binaryCachePublicKeys` or disable `requireSignedBinaryCaches` on the command line.
6. I can specify `binaryCachePublicKeys` or disable `requireSignedBinaryCaches` in `/etc/nixos/configuration.nix`, but it won't take effect until I successfully run `nixos-rebuild`
7. Goto 3.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"armv6l-linux"`
 - host os: `Linux 4.14.50, NixOS, 19.03.git.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64359
