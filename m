From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing test overflows int
Date: Fri, 29 May 2015 17:00:07 +0000
Message-ID: <8062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8062
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens on 15.06 and also when I checkout the default.nix from master.
I'm on i686.

```
github.com/vitrun/qart/gf256
github.com/vitrun/qart/coding
github.com/vitrun/qart/qr
github.com/syncthing/syncthing/cmd/syncthing
running tests
# github.com/syncthing/syncthing/cmd/syncthing
go/src/github.com/syncthing/syncthing/cmd/syncthing/random_test.go:19: constant 3440579354231278675 overflows int
FAIL    github.com/syncthing/syncthing/cmd/syncthing [build failed]
builder for ‘/nix/store/bdi3swxrhv1lwhda7ycdn6nz9ixivny9-go1.4-syncthing-0.11.6.drv’ failed with exit code 2
error: build of ‘/nix/store/bdi3swxrhv1lwhda7ycdn6nz9ixivny9-go1.4-syncthing-0.11.6.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8062
