From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Fri, 08 Mar 2019 12:14:52 +0000
Message-ID: <44601.c470908855@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-470908855
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk that's fine. What I've proposed is allow dependent types (muahaha) in module system. Then, if we do something like this:
```
      plugins = mkOption {
        type = listSelector cfg.package.pkgs;
        description = "bla";
      };
```
we can infer argument type from `cfg.package.pkgs`. I recall @ts468 implemented such infer function before.

Added benefit is that we can introspect that set, for example, in future interactive configurator:
```
$ nix-instantiate --eval ./nixos --arg configuration '{
     boot.isContainer = true; 
     services.postgresql.enable = true;
     services.postgresql.plugins = ps: with ps; [ pg_repack ];

}' -A options.services.postgresql.plugins.type.value -A options.services.postgresql.plugins.type.arg1

<LAMBDA>
{ cstore_fdw = <CODE>; pg_cron = <CODE>; pg_hll = <CODE>; pg_repack = <CODE>; pg_similarity = <CODE>; pg_topn = <CODE>; pgjwt = <CODE>; pgroonga = <CODE>; pgtap = <CODE>; plv8 = <CODE>; postgis = <CODE>; timescaledb = <CODE>; tsearch_extras = <CODE>; }
```
