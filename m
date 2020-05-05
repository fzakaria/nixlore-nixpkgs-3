From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/postgresql: Specify SyslogIdentifier= for the systemd service
Date: Tue, 05 May 2020 09:02:08 +0000
Message-ID: <86911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86911
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the systemd service for the PostgreSQL module logs messages with a cumbersome `SYSLOG_IDENTIFIER` such as `01vhcnp2c1jr9vyla2qlqnc35lc3jv1b-unit-script-postgresql-start`.

Could we specify an explicit `SyslogIdentifier=` with [`systemd.services.<name>.serviceConfig`](https://nixos.org/nixos/manual/options.html#opt-systemd.services._name_.serviceConfig) to use an easier to use identifier such as `postgresql`?

I suggest this because of an undesired behavior in systemd (<https://github.com/systemd/systemd/issues/2913>). Some journal fields such as `_SYSTEMD_UNIT` are not consistently attached to the journal logs making it difficult to work with the journal.

Notify maintainers
@thoughtpolice @danbst

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86911
