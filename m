From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for reloadable services
Date: Thu, 20 Mar 2014 01:16:47 +0000
Message-ID: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some services (e.g. `ngircd`) have support for reloading configuration files without stopping the service, which `systemd` supports with `ExecReload`. Unfortunately, as far as I can tell there's no good way to express something like "if, during activation, `/etc/ngircd.conf` changes but `/etc/systemd/system/ngircd.service` stays the same, do a `systemctl reload ngircd`" in the `NixOS`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1988
