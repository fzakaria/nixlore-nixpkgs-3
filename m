From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Wed, 28 Dec 2022 22:43:24 +0000
Message-ID: <39118.c1366964843@nixpkgs.nixlore.dev>
In-Reply-To: <39118@nixpkgs.nixlore.dev>
References: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118#issuecomment-1366964843
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/angelbox/nix/nixbox/-/blob/main/action/lib/rebuild

```
#!/usr/bin/env bash

systemd-run -E NIX_PATH \
            -E LOCALE_ARCHIVE \
            -t --wait /run/current-system/sw/bin/nixos-rebuild $@
```
