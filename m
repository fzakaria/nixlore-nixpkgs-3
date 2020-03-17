From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy: Create a mopidyPackages set
Date: Tue, 17 Mar 2020 06:38:30 +0000
Message-ID: <82651.c599902769@nixpkgs.nixlore.dev>
In-Reply-To: <82651@nixpkgs.nixlore.dev>
References: <82651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82651#issuecomment-599902769
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pull request! I cherry picked these two commits. This fixed the original issue I was complaining about in IRC (incompatible Python versions) but now I'm getting the following failure:
```
FAILED (errors=14)
Test failed: <unittest.runner.TextTestResult run=14 errors=14 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=14 errors=14 failures=0>
builder for '/nix/store/99gc95ysrwygjl3n422dp9mwy22bna8l-mopidy-local-sqlite-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/y9yzbaa8sjgk32s7qx7skk3wbn16kybl-mopidy-with-extensions-3.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vyjfglydhsf1av6azrk6is9385i7xfhr-unit-mopidy-scan.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sqdh210j5647zxfl8r8g5qnp9ifj9gmb-unit-mopidy.service.drv': 1 dependencies couldn't be built
```
To reproduce:
```
nix-build '<nixpkgs>' -A mopidy-local-sqlite
```
For reference/completeness, here's my mopidy config:
```
  config = let
    dataDir = config.services.mopidy.dataDir;
  in {

    services.mopidy = {
      enable = true;
      configuration = ''
      [mpd]
      hostname = 0.0.0.0
      [local]
      enabled = true
      library = sqlite
      media_dir = ${dataDir}/library
      scan_timeout = 1000
      scan_flush_threshold = 100
      scan_follow_symlinks = false
      excluded_file_extensions =
        .directory
        .html
        .jpeg
        .jpg
        .log
        .nfo
        .png
        .txt
      '';
      extensionPackages = [
        pkgs.mopidy-local-sqlite
      ];
    };

    # The default doesn't set permissions correctly
    systemd.services.mopidy.preStart = "mkdir -p ${dataDir} && chown -R mopidy:mopidy  ${dataDir} && chmod -R o-rwx ${dataDir}";

    networking.firewall.allowedTCPPorts = [
      6600 # MPD server
    ];
  }
```
