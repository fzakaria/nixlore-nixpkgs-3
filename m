From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corruption of user profile by one of nix standard tools
Date: Wed, 14 Mar 2018 15:57:33 +0000
Message-ID: <36989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36989
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My system is several days old, installed from scratch. I mainly used "nix-env -a/-q, nix-store --optimize, nixos-rebuild, nix-collect-garbage" while editing configuration.nix, used browser (palemoon) and leafpad text editor. I did nothing fancy/crazy like directly editing the files or links, and did not use non-standard tools. Its stable hardware, with ext4 and disks without errors. Also never installed a package into user profile (with "$ nix-env -i").

Today I finally decided to "$ nix-env -i firefox" and immediately got an error that "/nix/var/nix/profiles/per-user/<my_user_name_here>/" is not a symlink, which is very very similar to #12244.
Checking the contents, revealed that indeed there is "bin" FOLDER inside and no "profile" symlinks.

After doing the "# cd" into the directory, followed by "# rm -rf bin" and finally "# nix-collect-garbage" - the later prunes a lot of elements from the "/nix/store", which probably got stuck in there. Doing "nix-env -i" afterwards worked and also restored "profile" links. I did the "#nix-channel --verify --check-contents --repair" afterwards and there were no problems.

Again, I want to stress out that I didn't touch "nix-env -i" at all and something broke the profile links.
However someone might have a more organized profile and this bug is worth reporting to help locate the actual problem in the future.

The actual severity of this bug varies, depending on the contents of user profile (not user data, user home is fine)

### Steps to reproduce
Use the standard tools and it should happen at some point. I was unable to track the point when this happened though.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3149.ae0b65aacc6 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-unstable-18.03pre130932.cc4677c36ee, nixos-17.09.3149.ae0b65aacc6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36989
