From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Simple nixos module to enable configuration of freetds
Date: Sun, 22 Jun 2014 12:30:35 +0000
Message-ID: <3047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3047
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The freetds library relies on a few environment variables and a `freetds.conf` file for setting up connections.

This modules adds an easy way to write entries to `freetds.conf` and to setup the environment.

Example:

```
environment.freetds.MYDATABASE = 
    ''
    host = 10.0.2.100
    port = 1435
    tds version = 7.2
    '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3047
base-commit: 9883b5806a91c4d2512c1a2908bf1857d19b256a
