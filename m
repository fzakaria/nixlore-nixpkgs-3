From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/security/acme: Specify SyslogIdentifier= for systemd services
Date: Mon, 04 May 2020 16:20:35 +0000
Message-ID: <86797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86797
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, systemd services for the ACME modules log messages with a cumbersome `SYSLOG_IDENTIFIER` such as:
- `0z8ay39fv3nq5sry037gkh0ir25yqng0-unit-script-acme-selfsigned-example.com-start`.
-  `6nbb5ilfs4lw8dp940w1wr4i0581v6a7-acme-start`

Could we specify an explicit `SyslogIdentifier=` with [`systemd.services.<name>.serviceConfig`](https://nixos.org/nixos/manual/options.html#opt-systemd.services._name_.serviceConfig) to use easier to use identifiers such as :
- `acme-selfsigned-example.com`
- `acme-example.com`

I suggest this because of an undesired behavior in systemd (<https://github.com/systemd/systemd/issues/2913>). Some journal fields such as `_SYSTEMD_UNIT` are not consistently attached to the journal logs making it difficult to work with the journal.

Notify maintainers
@abbradar @fpletz @globin @m1cr0man

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86797
