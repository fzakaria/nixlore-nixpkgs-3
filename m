From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linkchecker runtime error
Date: Mon, 10 Oct 2016 11:05:26 +0000
Message-ID: <19419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19419
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

linkchecker fails to run due to dependency (requests2) version mismatch.
It is strange because nixpkgs requests2 version is 2.11.1 and should satisfy the requirement.
### Steps to reproduce

```
$ nix-shell -p $(nix-build -A linkchecker https://github.com/nixos/nixpkgs-channels/archive/nixos-unstable.tar.gz) --run "linkchecker"
This program requires Python requests 2.2.0 or later.
```

cc linkchecker maintainer @peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19419
