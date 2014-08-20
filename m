From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setting root's shell throws an error
Date: Wed, 20 Aug 2014 00:55:16 +0000
Message-ID: <3688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3688
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set `users.extraUsers.root.shell = "/bin/sh";` inside `configuration.nix` and it fails with something like this:
```
$ nixmy-rebuild test --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute `activationScript' of the derivation `nixos-14.10.git.1fc6d63' at /home/matej/workarea/nixpkgs/nixos/modules/system/activation/top-level.nix:100:7:
while evaluating the attribute `system.activationScripts.script' at /home/matej/workarea/nixpkgs/nixos/modules/system/activation/activation-script.nix:58:9:
while evaluating `textClosureMap' at /home/matej/workarea/nixpkgs/lib/strings-with-deps.nix:69:35, called from /home/matej/workarea/nixpkgs/nixos/modules/system/activation/activation-script.nix:76:18:
while evaluating `concatStringsSep' at /home/matej/workarea/nixpkgs/lib/strings.nix:34:33, called from /home/matej/workarea/nixpkgs/lib/strings-with-deps.nix:70:5:
while evaluating `fold' at /home/matej/workarea/nixpkgs/lib/lists.nix:26:19, called from /home/matej/workarea/nixpkgs/lib/strings.nix:35:5:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:33:8:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `id' at /home/matej/workarea/nixpkgs/lib/trivial.nix:9:8, called from undefined position:
while evaluating the attribute `text' at /home/matej/workarea/nixpkgs/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute `text' at /home/matej/workarea/nixpkgs/lib/strings-with-deps.nix:76:38:
while evaluating the attribute `text' of the derivation `merger' at /home/matej/workarea/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute `text' of the derivation `passwd' at /home/matej/workarea/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating `concatStringsSep' at /home/matej/workarea/nixpkgs/lib/strings.nix:34:33, called from /home/matej/workarea/nixpkgs/nixos/modules/config/users-groups.nix:262:5:
while evaluating `fold' at /home/matej/workarea/nixpkgs/lib/lists.nix:26:19, called from /home/matej/workarea/nixpkgs/lib/strings.nix:35:5:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:33:8:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/nixos/modules/config/users-groups.nix:262:33, called from undefined position:
while evaluating `mkPasswdEntry' at /home/matej/workarea/nixpkgs/nixos/modules/config/users-groups.nix:245:19, called from /home/matej/workarea/nixpkgs/nixos/modules/config/users-groups.nix:262:36:
while evaluating `concatStringsSep' at /home/matej/workarea/nixpkgs/lib/strings.nix:34:33, called from /home/matej/workarea/nixpkgs/nixos/modules/config/users-groups.nix:246:5:
while evaluating `fold' at /home/matej/workarea/nixpkgs/lib/lists.nix:26:19, called from /home/matej/workarea/nixpkgs/lib/strings.nix:35:5:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:33:8:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/strings.nix:15:32, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating the attribute `shell' at /home/matej/workarea/nixpkgs/lib/attrsets.nix:135:44:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/modules.nix:26:45, called from /home/matej/workarea/nixpkgs/lib/attrsets.nix:135:52:
while evaluating the attribute `value' at /home/matej/workarea/nixpkgs/lib/modules.nix:182:9:
while evaluating the option `users.extraUsers.root.shell':
while evaluating `id' at /home/matej/workarea/nixpkgs/lib/trivial.nix:9:8, called from /home/matej/workarea/nixpkgs/lib/modules.nix:180:15:
while evaluating `fold' at /home/matej/workarea/nixpkgs/lib/lists.nix:26:19, called from /home/matej/workarea/nixpkgs/lib/modules.nix:173:11:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:33:8:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/modules.nix:173:22, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating anonymous function at /home/matej/workarea/nixpkgs/lib/modules.nix:173:22, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:14:
while evaluating `fold'' at /home/matej/workarea/nixpkgs/lib/lists.nix:29:15, called from /home/matej/workarea/nixpkgs/lib/lists.nix:32:34:
while evaluating `mergeOneOption' at /home/matej/workarea/nixpkgs/lib/options.nix:59:25, called from /home/matej/workarea/nixpkgs/lib/modules.nix:176:14:
The unique option `users.extraUsers.root.shell' is defined multiple times, in `/etc/nixos/configuration.nix' and `/home/matej/workarea/nixpkgs/nixos/modules/config/users-groups.nix'.
```
also, I tried inside a container to minimize the chance of conflicts
```
let
  pkgs = import <nixpkgs> {};
  name = "bob";
  nixrehash_src = pkgs.fetchgit {
    url = "https://github.com/kiberpipa/nix-rehash";
    rev = "0fe67d3691a61ed64cfa8f20d03a088880595a9f";
    sha256 = "1q469mplwyvzm3r8nzz5s9afjfq8q9jh72mmwlzcd14hh5h65cpx";
  };
in
  with pkgs.lib;
  with pkgs;
{
  container = (import nixrehash_src).reContain {
    inherit name;
    configuration = [{
      users.extraUsers.root.shell = "/bin/sh" ;
    }];
  };
}
```
(saved to `bob.nix` and I am using reContain because it was easier for me at time of debugging)
and run it with `nix-build bob.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3688
