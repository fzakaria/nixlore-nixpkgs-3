From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meta issue about kernel configuration
Date: Wed, 18 Sep 2019 08:59:38 +0000
Message-ID: <69014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69014
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue lists steps I intend to follow to improve kernel integration into nixos.
Mainly I would like nixpkgs to be able to mark kernel configuration entries as dependencies.
For instance enabling bcc, should enable CONFIG_BPF or at least check that it is available.
Ideally I would like to make it easier to compose/override kernel configurations as the current process
is quite tricky (you gotta choose carefully between override/overrideAttrs).


- [ ] check the generated kernel config against the specified/requested config (https://github.com/NixOS/nixpkgs/pull/69013)
- [ ] replace the perl code to check the config https://github.com/NixOS/nixpkgs/blob/e598c4001fda0088506cdc12bf8053705c46676d/pkgs/os-specific/linux/kernel/generate-config.pl#L124 with lib.kernel.loadConfig.
- [ ] enforce structuredConfig (get rid of configuration as strings ? rename extraStructruredConfig to extraConfig)
- [ ] let derivations specify their kernel dependencies (via meta hints as in https://github.com/NixOS/nixpkgs/pull/55755 ? a specific type of derivation in propagatedBuildInputs ?)
- [ ] build a config that respects package dependencies. Might be very tricky but at least check the final config 


Related issues:
https://github.com/NixOS/nixpkgs/issues/41103
https://github.com/NixOS/nixpkgs/issues/2296
https://github.com/NixOS/nixpkgs/issues/20187

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69014
