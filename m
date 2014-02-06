From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Support for New Relic system monitor daemon
Date: Thu, 06 Feb 2014 02:19:02 +0000
Message-ID: <1687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1687
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches add support for the New Relic `nrsysmond` binary as a package named `newrelic_sysmond`, along with a NixOS `systemd` module. The package only installs the binary while all the configuration is left in the module (I imagine most people won't care about this unless they're running NixOS anyway.)

The binary itself is proprietary but otherwise has very runtime minimal dependencies (glibc 2.5+ only), so patching it to work is quite trivial.

The daemon runs as user `newrelic` with uid `102`. Using it is as simple as setting `services.nrsysmond.enable` to `true` and `services.nrsysmond.license` to your New Relic license key. Everything else sets a sensible default (including `ssl=true` which, in a bizarre twist, is not enabled by default in their example configuration...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1687
base-commit: 19027ca0a6f3ee348d4a36d63cb98c8638d9097f
