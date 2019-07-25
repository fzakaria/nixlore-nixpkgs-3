From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 12:46:32 +0000
Message-ID: <63799.c515029065@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-515029065
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst wrote:
> @pacien oh, there is one more issue. You create a new user `walreceiver`, which stores some state on disk. Without settting uid/gid explicitly, the uid/gid of this user may change between deployments (if it is not specified, it is allocated from shared pool of uids)
> 
> https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/misc/ids.nix

That file says ["don't use uids above 399!"](https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/misc/ids.nix#L343) and we're dangerously approaching this limit.
Maybe should we just use the existing `postgres` user for this module to avoid taking another UID and GID?
