From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Thu, 02 Apr 2020 17:40:31 +0000
Message-ID: <83770.c607992517@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-607992517
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already discusses. We now officially deviate from official PostgreSQL recommendations to use `/tmp` as a default socket directory.

This has no consequences for nixos service, but `pg_ctl` and `psql` without nixos service now requires explicit socket directory configuration.

- for `psql`: set `PGHOST=/tmp`
- for `pg_ctl`: add `-o "-k /tmp"` argument

(an example: https://github.com/NixOS/hydra/pull/648/files)

The rational for this breaking change is described in https://github.com/NixOS/nixpkgs/pull/57677. TLDR is 1) `/tmp` sockets can be hijacked by another user and 2) Ubuntu/Debian also change default location to `/var/run/postgresql`, so in fact, `psql` from nixpkgs starts working without any configuration (previously it required host explicitly for local connections)
