From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ZNC: SSL file configurations (WIP)
Date: Mon, 01 Aug 2016 15:38:44 +0000
Message-ID: <17427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17427
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to #17394.
Added the configuration options to the ZNC module:

``` nix
services.znc = {
  confOptions = {
       sslCert = "${config.security.acme.directory}/domain.tld/fullchain.pem";
       sslKey = "${config.security.acme.directory}/domain.tld/key.pem";
  };
};
```

Updated ZNC 1.6.3 to an in-development version to support the settings above. At the moment, raw patches are used.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17427
base-commit: 9c15bb703155d480a70be4f7d202ba20a1e9a6e4
