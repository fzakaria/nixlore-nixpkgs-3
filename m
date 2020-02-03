From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change `nix.maxJobs` default to reflect remote builds
Date: Mon, 03 Feb 2020 21:25:31 +0000
Message-ID: <79183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79183
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nix/issues/1216#issuecomment-581609266

This ensures that remote builds don't inadvertently exhaust the available
`nixbld*` users when dealing with over 32 cores

###### Things done

I did an ad-hoc test of this change against the following file:

```nix
let
  nixos = import ../nixpkgs/nixos {
    system = "x86_64-linux";

    configuration.nix = {
      distributedBuilds = true;

      maxJobs = 32;

      buildMachines = [
        { hostName = "example.com";
          sshUser = "example";
          sshKey = "/root/.ssh/id_rsa";
          system = "x86_64-linux";
          maxJobs = 32;
          speedFactor = 1;
          supportedFeatures = [ "kvm" ];
          mandatoryFeatures = [ "perf" ];
        }
      ];
    };
  };

in
  nixos.config.nix.nrBuildUsers
```

Before this change the above file evaluates to `32`.  After this change it evaluates to `64`.  When I set `distributedBuilds` to `false` the result changes back to `32`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79183
base-commit: ca00a3f302710cb1e0317fd11294b773c9385f46
