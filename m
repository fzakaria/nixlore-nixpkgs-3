From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dovecot service: refactor module
Date: Wed, 09 Dec 2015 09:54:30 +0000
Message-ID: <11573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11573
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit improves several things in the dovecot service module. By default it is completely compatible with old configurations and should not introduce any issues. The only thing that might be problematic is that it does use `pkgs.dovecot22` (configurable) as default instead of 2.1._. We might consider making this version the default in pkgs anyway—is there a reason for still keeping 2.1._?

Here is a list of changes:
- add type annotations
- make use of `types.nullOr *` instead checking against empty strings
- add `package` config var, everyone can choose their own package now
- add `modules` option for external plugins, just add `pkgs.dovecot_pigeonhole` to it and your ready to go with managed sieve
- make PAM optional while still being the default
- make `sslCACert` optional, `sslServerKey` and `sslServerCert` are enough for working crypto
- use `/run/dovecot2` instead of `/var/run/dovecot2` (it links to the same location anyway)
- add some more assertions
- add `keys.target` dependency (more below)

About `keys.target`: I am using nixops' `deploy.keys` for passdb and ssl cert uploads. These will be uploaded after ssh has bee started. At this point dovecot (other services as well) has already failed because it could not access the keys. That's why many services fail on my machines directly after a reboot.

The `keys.target` is present on every NixOS machine. Usually it only depends on `run-keys.mount` (mount tmpfs). Nixops hooks into this and makes key uploads a dependency of `keys.target`. This way dovecot will either wait until all keys were present or just start if there aren't any (after the mount).

We should consider either adding this to nearly every service out there or adding `keys.target` as a dependency to `multi-user.target`.

Besides the other service authors this might be interesting to dovecots maintainers as well: @viric @peti @rickynils 

Waiting for your thoughts :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11573
base-commit: 98bd11125f0513e2c04ddf6a8faa06f2b6673fea
