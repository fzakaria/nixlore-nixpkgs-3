From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot override fontconfig
Date: Mon, 24 Feb 2014 12:43:01 +0000
Message-ID: <1827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1827
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no way to add high-priority, system-wide fontconfig configuration file.

In conventional Linux systems, we can write `/etc/fonts/conf.d/99-overrideall` to override font configurations. (e.g. overriding `60-latain.conf` or `65-nonlatain.conf` to modify font priorities.)
We cannot utilize `local.conf` since it is loaded from `51-local.conf` and is overridden by `60-latain` and others.

`/etc/fonts/fonts.conf` includes both `/etc/fonts/conf.d` and `${fontconfig}/etc/fonts/conf.d`, but `/etc/fonts/conf.d` is included before `${fontconfig}/etc/fonts/conf.d`, so that all configurations in `/etc/fonts/conf.d` are overridden by configurations in `${fontconfig}/etc/fonts/conf.d`.
## Possible fixes
- Add a NixOS option that generates `${fontconfig}/etc/fonts/conf.d/99-overrideall`
- Add a NixOS option that add/remove arbitrary files to/from `${fontconfig}/etc/fonts/conf.d/`
- Include `/etc/fonts/conf.d` _after_ `${fontconfig}/etc/fonts/conf.d` so that administrators can generate configuration files using `environment.etc`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1827
