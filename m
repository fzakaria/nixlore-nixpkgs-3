From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services/misc/bepasty: init at 2015-10-21
Date: Wed, 21 Oct 2015 14:00:48 +0000
Message-ID: <10512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10512
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module implements a way to start one or more bepasty servers.
It supports configuring the listen address of gunicorn and how bepasty
behaves internally.

Configuring multiple bepasty servers provides a way to serve pastes externally
without authentication and provide creating,listing,deleting pastes interally.
nginx can be used to provide access via hostname + listen address.

`configuration.nix`:

```
services.bepasty = {
  enable = true;
  servers = {

    internal = {
      defaultPermissions = "admin,list,create,read,delete";
      secretKey = "secret";
      bind = "127.0.0.1:8000";
    };

    external = {
      defaultPermissions = "read";
      bind = "127.0.0.1:8001";
      secretKey = "another-secret";
    };
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10512
base-commit: 03b1d6d3c55d3bb0bd267d22cae82fcbc09f1b86
