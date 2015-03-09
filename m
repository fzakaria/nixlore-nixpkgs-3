From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxWrapper has become unfree
Date: Mon, 09 Mar 2015 11:08:48 +0000
Message-ID: <6727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6727
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6ed1d9f525643ca7087a1e9a85f80664a058c0dc seems to have added a dependency in `faac`, which is unfree. As a result, Hydra can no longer build `firefoxWrapper` (and some other tools):

```
in job ‘audacious.x86_64-linux’:
Package ‘faac-1.28’ in ‘/nix/store/ndky2g5zmafg173n14whykhqzbcw8a7j-git-export/pkgs/development/libraries/faac/default.nix:26’ has an unfree license ‘{"free":false,"fullName":"Unfree redistributable","shortName":"unfreeRedistributable"}’ which is not whitelisted, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.


in job ‘firefoxWrapper.x86_64-linux’:
Package ‘faac-1.28’ in ‘/nix/store/ndky2g5zmafg173n14whykhqzbcw8a7j-git-export/pkgs/development/libraries/faac/default.nix:26’ has an unfree license ‘{"free":false,"fullName":"Unfree redistributable","shortName":"unfreeRedistributable"}’ which is not whitelisted, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.


in job ‘ffmpeg.x86_64-linux’:
Package ‘faac-1.28’ in ‘/nix/store/ndky2g5zmafg173n14whykhqzbcw8a7j-git-export/pkgs/development/libraries/faac/default.nix:26’ has an unfree license ‘{"free":false,"fullName":"Unfree redistributable","shortName":"unfreeRedistributable"}’ which is not whitelisted, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6727
