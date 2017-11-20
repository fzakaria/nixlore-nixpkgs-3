From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-jdbc: init at 3.20.0
Date: Mon, 20 Nov 2017 03:41:01 +0000
Message-ID: <31816.c345583550@nixpkgs.nixlore.dev>
In-Reply-To: <31816@nixpkgs.nixlore.dev>
References: <31816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31816#issuecomment-345583550
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: 

This is a jdbc driver. It should be use like `mysql_jdbc` and `postgresql_jdbc`. A
hypothetical example:

~~~{.nix}
  squirrel-sql = callPackage ../development/tools/database/squirrel-sql {
    drivers = [ mysql_jdbc postgresql_jdbc sqlite-jdbc ];
  };
~~~

The drivers will get brought in `CLASSPATH` and used by the executable. It can also be loaded dynamically as with:

~~~
schemaspy -t sqlite2 -dp /nix/store/gmdv9vva8gc42h0plhafzmic0d5rgn29-sqlite-jdbc-3.20.0/share/java/sqlite-jdbc-3.20.0.jar
~~~

Also, when added as `buildInputs`, it should automatically get part of `CLASSPATH`.
