From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mysql.initialDatabases.=E2=80=A6.schema_is_not_of_type_`nul?= =?utf-8?q?l_or_path`?=
Date: Sun, 31 Mar 2019 11:26:28 +0000
Message-ID: <58582.c478333151@nixpkgs.nixlore.dev>
In-Reply-To: <58582@nixpkgs.nixlore.dev>
References: <58582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58582#issuecomment-478333151
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schneefux what's your intention with `schema = "";`? If you want to create an empty database, the intention is to use `schema = null;`. As this is the default, the idea is indeed to use
```
initialDatabases = [
    { name = "nextcloud"; }
  ];
```
but as there is a default value now, the previous check “is that attribute defined” broke.

The `schema = "";` previously worked because the creation script silently falls through if the schema file does not exist, which is bad. I'll create a PR to document this, and to fix the bug.
