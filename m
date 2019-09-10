From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: fix postgresql/redis test
Date: Tue, 10 Sep 2019 20:56:35 +0000
Message-ID: <68441.c530115966@nixpkgs.nixlore.dev>
In-Reply-To: <68441@nixpkgs.nixlore.dev>
References: <68441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68441#issuecomment-530115966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[13:56:11] jon@jon-workstation ~/projects/nixpkgs (fix-nextcloud-test)
$ nix-build -A nixosTests.nextcloud
...
/nix/store/2nxdzpzg9qzcy939x90sslrlp7xl3yaa-vm-test-run-nextcloud-basic
/nix/store/yijda41za53xfjzp9yhchbwy8prvbzrd-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/3qs676zszr24ra2vyk1c4mfhmhwaa639-vm-test-run-nextcloud-with-postgresql-and-redis
```
```
[13:56:47] jon@jon-workstation ~/projects/nixpkgs (master)
$ nix-build -A nixosTests.nextcloud
...

error: The option `services.redis.user' is used but not defined.
(use '--show-trace' to show detailed location information)
```
