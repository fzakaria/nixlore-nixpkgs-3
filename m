From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Tue, 04 Dec 2018 17:20:27 +0000
Message-ID: <51510.c444182479@nixpkgs.nixlore.dev>
In-Reply-To: <51510@nixpkgs.nixlore.dev>
References: <51510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51510#issuecomment-444182479
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, the early versions have already been patched as well, so this fix is obsolete:
```
pkgs/development/compilers/gcc/5/default.nix
56:      [ ../use-source-date-epoch.patch ]

pkgs/development/compilers/gcc/4.9/default.nix
58:      [ ../use-source-date-epoch.patch ../parallel-bconfig.patch ./parallel-strsignal.patch ]

pkgs/development/compilers/gcc/6/default.nix
56:      [ ../use-source-date-epoch.patch ]
```
