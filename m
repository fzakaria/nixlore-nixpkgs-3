From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: users-groups module: per-user packages should use `buildEnv` instead of `symlinkTree`.
Date: Sat, 04 Nov 2017 16:25:16 +0000
Message-ID: <31253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31253
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Like that:

```nix
let

    immutableProfile = paths:
      pkgs.buildEnv {
        name = "immutable-profile";
        inherit paths;
        inherit (config.environment) pathsToLink extraOutputsToInstall;
        inherit (config.system.path) ignoreCollisions postBuild;
      };

in _
```

Cf. https://github.com/michalrus/dotfiles/blob/e93c62278b7e5698bad865f01d1df0407d627555/nixos-config/modules/user-profiles.nix#L27-L33

This way, we exactly reproduce what building the global system does.

Only some files should be symlinked to from within a profile, and we already know which ones. Using `buildEnv` and inheriting its args like that does just that.

Original PR using `symlinkTree`: #25712.

/cc @4z3 @Mic92 @edolstra @garbas @fpletz @nbp @edef1c 

## Technical details

* System: 17.09 a86c8599a464f5718241f79dc52d1cb8ad19b261
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31253
