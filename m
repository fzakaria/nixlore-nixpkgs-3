From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.9 -> 1.47.10
Date: Wed, 01 May 2019 02:01:37 +0000
Message-ID: <60564.r232476703@nixpkgs.nixlore.dev>
In-Reply-To: <60564@nixpkgs.nixlore.dev>
References: <60564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60564#pullrequestreview-232476703
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds OK with:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/r-ryantm/nixpkgs/archive/auto-update/help2man.tar.gz"; }) {}; pkgs.help2man)'
```
Tests OK with:
```
man <(./result/bin/help2man ./result/bin/help2man)
```
Showing a sensible-looking man page

Reviewed-by: endgame <endgame@users.noreply.github.com>
