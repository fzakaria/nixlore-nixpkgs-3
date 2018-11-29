From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Thu, 29 Nov 2018 00:01:18 +0000
Message-ID: <50328.r179575911@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#pullrequestreview-179575911
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You don`t need to set any of these meta attributes

```
downloadPage = foo;
priority = 0;
broken = false;
updateWalker = true;
```

`downloadPage` could be useful but we already know where we can download python packages from (pypi.org).

Additionally you've set `platforms` to `all`. This is already set to automatically to https://github.com/NixOS/nixpkgs/blob/1b6a4d3979f13f990617d32ee9ec99b1f02673ec/pkgs/development/interpreters/python/mk-python-derivation.nix#L106
which should be sufficient.
