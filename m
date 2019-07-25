From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 15:05:31 +0000
Message-ID: <63799.c515082020@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-515082020
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the UID and GID attributes aren't merged when both modules are enabled:
```
error: The unique option `users.users.postgres.uid' is defined multiple times, in `/home/kea/code/nix/nixpkgs/nixos/modules/services/backup/postgresql-wal-receiver.nix' and `/home/kea/code/nix/nixpkgs/nixos/modules/services/databases/postgresql.nix'.
```
