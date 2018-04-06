From: "Shkiv" <Shkiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TimescaleDB-0.9.1 fails on NixOS 17.09 with PostgreSQL10
Date: Fri, 06 Apr 2018 13:11:42 +0000
Message-ID: <38469.c379248717@nixpkgs.nixlore.dev>
In-Reply-To: <38469@nixpkgs.nixlore.dev>
References: <38469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38469#issuecomment-379248717
X-GitHub-Login: Shkiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hack:
Install one another PostgreSQL extension (postage for example):
```
extraPlugins = [
  timescaledb
  (pkgs.postage.override { postgresql = pkgs.postgresql100; })
];
```
then change
```diff
- timescaledb = callPackage <fleet/nixpkgs/timescaledb-0.10.nix> { };
+ timescaledb = callPackage <fleet/nixpkgs/timescaledb-0.10.nix> { postgresql = pkgs.postgresql100; };
```
and it works
