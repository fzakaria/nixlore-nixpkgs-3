From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.evalModules: module order is reversed
Date: Thu, 28 Feb 2019 13:19:23 +0000
Message-ID: <56519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56519
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After playing around with `lib.evalModules` I noticed that the modules are applied in reverse order.
This is because of the `reverseList` call when merging the modules.

 https://github.com/NixOS/nixpkgs/blob/410650c1283b3a7127e38109fbc7cccfac568210/lib/modules.nix#L64

The real problem is however that for each submodule (`lib.types.submodule`) the module list gets reversed again!

My thoughts:
* The `reverseList` should be removed from `evalModules`
* Why was it in there in the first place?
* What would be the impact on a users `configuration.nix`?

### Steps to reproduce
```nix
(import <nixpkgs/lib>).evalModules {
  modules = [
    # this defines the options:
    #   list         (no submodules)
    #   sub.list     (one submodule)
    #   sub.sub.list (two nested submodules)
    ({ lib, ...}: with lib; with types; {
      options.list = mkOption { type = listOf str; };

      options.sub = mkOption {
        type = (submodule {
          options.list = mkOption {
            type = listOf str;
          };

          options.sub = mkOption {
            type = (submodule {
              options.list = mkOption {
                type = listOf str;
              };
            });
          };
        });
      };
    })

    {
      config.list = [ "1" ];
      config.sub.list = [ "1" ];
      config.sub.sub.list = [ "1" ];
    }

    {
      config.list = [ "2" ];
      config.sub.list = [ "2" ];
      config.sub.sub.list = [ "2" ];
    }

    {
      config.list = [ "3" ];
      config.sub.list = [ "3" ];
      config.sub.sub.list = [ "3" ];
    }
  ];
}
```
No submodules -> one call to`lib.reverseList` -> reversed
```console
$ nix eval -f default.nix config.list
[ "3" "2" "1" ]
```
One submodule -> two calls to `lib.reverseList` -> not reversed
```console
$ nix eval -f default.nix config.sub.list
[ "1" "2" "3" ]
```
Two submodules -> three calls to `lib.reverseList` -> reversed
```console
$ nix eval -f default.nix config.sub.sub.list
[ "3" "2" "1" ]
```
When removing the `reverseList` from `lib/modules.nix` I get the expected result: `[ "1" "2" "3" ]` for `config.list`, `config.sub.list` and `config.sub.sub.list`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 19.09.git.80812af (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre170705.1233c8d9e9b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56519
