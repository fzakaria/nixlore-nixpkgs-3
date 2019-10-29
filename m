From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Tue, 29 Oct 2019 08:10:17 +0000
Message-ID: <71860.c547303880@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-547303880
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's still significant:

staging:
```
$ nix path-info -Sh ./result
/nix/store/cx2hq38vbl65b924iqrj50g8faixq253-mariadb-connector-c-3.1.4     48.5M
```
pr:
```
$ nix path-info -Sh ./result
/nix/store/0xj2649x88krvaaxvkmw3n7fi1qpr2jv-mariadb-connector-c-3.1.4     36.9M
```
