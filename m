From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwm: 5.6 -> 6.3, and myself as maintainer
Date: Sun, 29 Sep 2019 14:33:12 +0000
Message-ID: <70018.c536307211@nixpkgs.nixlore.dev>
In-Reply-To: <70018@nixpkgs.nixlore.dev>
References: <70018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70018#issuecomment-536307211
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome @mkf, I hope [RFC-0053: defining pull-request workflow](https://github.com/NixOS/rfcs/pull/53) will make this process clearer.

I've picked the latest version from [repology/projects/cwm](https://repology.org/project/cwm/versions).

You could import this PR to your *configuration.nix* and test from there.
```
environment.systemPackages = with pkgs; [
  (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/pull/70018/head.tar.gz) {}).cwm
];
```
