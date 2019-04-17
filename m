From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cracklib: 2.9.6 -> 2.9.7, generate dictionary from wordlists
Date: Wed, 17 Apr 2019 23:49:09 +0000
Message-ID: <56805.c484302786@nixpkgs.nixlore.dev>
In-Reply-To: <56805@nixpkgs.nixlore.dev>
References: <56805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56805#issuecomment-484302786
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the cross build:
```
create-cracklib-dict "."/dicts/*
/nix/store/yjkch3aia9ny4dq42dbcjrdwqb1y8c33-bash-4.4-p23/bin/bash: line 4: create-cracklib-dict: command not found
```
Adding `buildPackages.cracklib` to `nativeBuildInputs` gets a little further, but it still needs more debugging.
