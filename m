From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Handle submodules for type "either"
Date: Sat, 19 Mar 2016 18:11:16 +0000
Message-ID: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the `either` type only handled "flat" types, so you couldn't do something like:

``` nix
{
  type = either int (submodule {
    options = ...;
  });
}
```

Not only caused this the submodule's options not being checked but also
not show up in the documentation.

This was something we stumbled on with #13916.

Cc: @edolstra, @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14053
base-commit: 009fd5ef77c37d3c6412fe96ae3d3c432f5221df
