From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup PostgreSQL for state version 17.09
Date: Mon, 29 May 2017 22:04:17 +0000
Message-ID: <25753.c304736707@nixpkgs.nixlore.dev>
In-Reply-To: <25753@nixpkgs.nixlore.dev>
References: <25753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25753#issuecomment-304736707
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp I would also slightly prefer that the default is moved to `/var/lib/postgresql/$psqlSchema` since most applications store state under `/var/lib` and other distributions also store their PostgreSQL databases under `/var/lib`:

OS | $PGDATA
--------|--------------------------------------------
Ubuntu | `/var/lib/postgresql/$psqlSchema/$cluster`
Debian | `/var/lib/postgresql/$psqlSchema/$cluster`
Gentoo | `/var/lib/postgresql/$psqlSchema/data`
Arch | `/var/lib/postgres/data`
Fedora | `/var/lib/pgsql/data`
