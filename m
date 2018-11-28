From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgresql-libpq fails to link on Darwin
Date: Wed, 28 Nov 2018 00:52:00 +0000
Message-ID: <50902.c442276324@nixpkgs.nixlore.dev>
In-Reply-To: <50902@nixpkgs.nixlore.dev>
References: <50902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50902#issuecomment-442276324
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I think I see what's going on here, adding `postgresql.lib` *before* `postgresql` fixes the issue. I think it's finding the static libraries first and tries to use those instead. I see some stuff in the postgresql expression that's supposed to remove the static libraries.

There's a good chance that making this also handle `*.dylib` files will fix the issue without the workaround in the haskell package.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/default.nix#L73-L75
