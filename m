From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 06:38:34 +0000
Message-ID: <63799.c514917459@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-514917459
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien oh, there is one more issue. You create a new user `walreceiver`, which stores some state on disk. Without settting uid/gid explicitly, the uid/gid of this user may change between deployments (if it is not specified, it is allocated from shared pool of uids)

https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/misc/ids.nix
