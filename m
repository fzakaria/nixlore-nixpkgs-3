From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhparams module: Generate Diffie-Hellman parameters
Date: Sun, 06 Dec 2015 15:53:51 +0000
Message-ID: <11505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11505
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new module generates Diffie-Hellman parameters for TLS-enabled services by leveraging `environment.etc`. The parameters file is stored in the Nix store and is parametrized with both the hostname, hostid and path to prevent using the same set of parameters on all NixOS hosts.
Parameters will still be cached on a host/path basis in the Nix store, so they won't be regenerated on rebuilds.

Example:

``` nix
  security.dhparams = {
    "nginx/dhparam.pem" = { };
    "ssl/dhparam-2048.pem".bits = 2048;
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11505
base-commit: b89514eced6d32203982c54e0ad8c2f83dbca900
