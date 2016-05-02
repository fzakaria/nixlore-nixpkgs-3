From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql service: remove redundant services.postgresql.package option
Date: Mon, 02 May 2016 08:49:38 +0000
Message-ID: <15098.c216151164@nixpkgs.nixlore.dev>
In-Reply-To: <15098@nixpkgs.nixlore.dev>
References: <15098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15098#issuecomment-216151164
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the previously listed problems:
- This will cause a massive rebuild if you change the PostgreSQL version, because stuff like Qt and KDE depend on PostgreSQL.
- It's long been on the to do list to make the postgresql service (and others) support multiple instances, in which case it would be desirable to be able to do:

```
services.postgresql.instances.production = {
  package = pkgs.postgresql94;
  ...
};
services.postgresql.instances.test = {
  package = pkgs.postgresql96;
  ...
};
```
