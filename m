From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Rework dovecot module, add and update plugins, default Dovecot to 2.2
Date: Sun, 10 Jan 2016 04:56:54 +0000
Message-ID: <12290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12290
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes quite a few changes into our Dovecot packages and modules:
- `dovecot` now defaults to `dovecot22`. `dovecot_pigeonhole` doesn't even build with the old version, and we support it better via our patches.
- `dovecot_pigeonhole` is updated, and `dovecot_antispam` is added as new Dovecot plugins.
- Our modules directory patch now changes modules dir into `/etc/dovecot/modules`. This gives us cleaner NixOS module (`environment.etc` instead of `preStart` script).
- `ExecReload` command is added.
- Dovecot users and groups now added only if their names haven't changed (as per our convention in other modules).
- We now create `/run/dovecot2` via systemd.
- New `protocols` option is introduced. My own use case is `sieve` protocol, I imagine it can be used for other protocols added by plugins.
- `sieveScripts` option is added, which allows us to specify system-wide Sieve scripts which will be compiled automatically.
- `mailUser` and `mailGroup` options added -- primarily because `pigeonhole` uses daemon with `mail_uid` user to access system-wide sieve scripts (and to store cache files).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12290
base-commit: 9fe72b34edc978c3a034419439f7ac0e110e175d
