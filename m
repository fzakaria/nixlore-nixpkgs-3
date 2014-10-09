From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document release process for NixOS
Date: Thu, 09 Oct 2014 16:26:06 +0000
Message-ID: <4442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4442
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to be better organized and ready for release, we should document what needs to be done before the release together with an informative schedule.
# A month before the release
- send a warning email to nix-dev and talk to Eelco/others what should be part of the release.
# At branch off time
- Rename `rl-unstable.xml` -> `rl-1509.xml`
- create the branch
- `git tag -a -m "Release 15.09-beta" 15.09-branch-off && git push --tags`
  - Note: the the commit that should be tagged: `git merge-base master release-15.09`.
- hard lock the branch on github (so people can't force push)
- bump `system.defaultChannel` attribute in `nixos/modules/misc/version.nix`, see https://github.com/NixOS/nixpkgs/compare/bdf161ed8d21...6b63c4616790
- update `versionSuffix` in `nixos/release.nix`, see https://github.com/NixOS/nixpkgs/compare/bdf161ed8d21...6b63c4616790 (`git log --format=%an|wc -l` to get commit count)
- `echo -n "16.09" > .version` in master
- pick a new name for unstable branch, see https://github.com/NixOS/nixpkgs/commit/b8a4095003e27659092892a4708bb3698231a842
- Create an issue for tracking ZHF progress
- check http://monitor.nixos.org/vulnerable for vulnerable packages
- create two Hydra jobsets (release and release-small)
# Before release
- generate nixops images for this release (EC2/GCE/VB)
- release nixops (currently only Rob can do that)
- release nix (currently only Eelco can do that), make sure fallback is updated https://github.com/NixOS/nixpkgs/commit/53710c752a85f00658882531bc90a23a3d1287e4
- edit changelog at `nixos/doc/manual/release-notes/rl-1509.xml` (double check desktop versions are noted)
  - get all new NixOS modules `git di release-14.12..release-15.09 nixos/modules/module-list.nix|grep ^+`
  - note systemd and Nix updates
# At release time
- `git tag -s -a -m "Release 15.09" 15.09`
- update https://nixos.org/wiki/Template:Nixos_stable_channel
- update http://nixos.org/nixos/download.html
- update http://nixos.org/nixos/manual/
- Get number of commits for the release: `git log release-14.04..release-14.12 --format=%an|wc -l`
- Commits by contributor: `git log release-14.04..release-14.12 --format=%an|sort|uniq -c|sort -rn`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4442
