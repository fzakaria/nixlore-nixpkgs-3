From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd module: add option to specify generators
Date: Sat, 26 Sep 2015 16:38:09 +0000
Message-ID: <10076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10076
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the configuration option `systemd.generators` to specify systemd system-generators. The option allows to either add new system-generators to systemd, or to override or disable the system-generators provided by systemd.

Internally, the configuration option `systemd.generators` maps onto the `environment.etc` configuration option. Having a convenience wrapper around `environment.etc` helps to group the systemd system-generator configuration more easily with other `systemd...` configurations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10076
base-commit: 457878482000f59133487772e66971e2e797c8a6
