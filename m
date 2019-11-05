From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make oa_ded link as well as openarena.
Date: Tue, 05 Nov 2019 09:30:13 +0000
Message-ID: <71122.c549739372@nixpkgs.nixlore.dev>
In-Reply-To: <71122@nixpkgs.nixlore.dev>
References: <71122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71122#issuecomment-549739372
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renaming `openarena-server` to `oa_ded` has broken https://github.com/NixOS/nixpkgs/blob/2921e8a82a2d8f1013cd80b099bbf99e11714ddb/nixos/modules/services/games/openarena.nix#L46 and consequently openarena's test: https://hydra.nixos.org/build/105060313/nixlog/9

```
machine# [    6.863817] systemd[636]: openarena.service: Failed at step EXEC spawning /nix/store/k493fk4ms79mzpks86v763850j5x8lmz-openarena-0.8.8/bin/openarena-server: No such file or directory
```
