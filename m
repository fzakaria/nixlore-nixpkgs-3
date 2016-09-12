From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audio services: use mkEnableOption
Date: Mon, 12 Sep 2016 02:40:15 +0000
Message-ID: <18524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18524
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many, many services use the following snippet:

``` nix
      enable = mkOption {
        default = false;
        type = types.bool;
        description = ''
          Whether to enable Mopidy, a music player daemon.
        '';
      };
```

That's why `mkEnableOption` was created! 

``` nix
  mkEnableOption = name: mkOption {
    default = false;
    example = true;
    description = "Whether to enable ${name}.";
    type = lib.types.bool;
  };
```

KISS, DRY, etc. I wrote the following (unreadable) script:

``` bash
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p ag

cd "$1"

for file in $(IFS=\n ag -l "enable = mkOption"); do
  perl -0777 -p -i -e 's/(.+?)enable\s+=\s+mkOption\s+\{.+?to enable (.+?)\..+?};/\1enable = mkEnableOption "\2";/igs' "$file"
done
```

which I propose we use on everything in `nixos/modules`. I wanted to create this small PR first to discuss the possible implications of that massive change before actually implementing it. 

We'd definitely need to be cautious about only using this function on services that are disabled by default. 

What do y'all think? 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18524
base-commit: 7be55e7f717a22614ea93786b4d99a3706b9f2d6
