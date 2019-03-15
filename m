From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 15 Mar 2019 11:43:07 +0000
Message-ID: <56720.c473255201@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-473255201
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse: Hmmm... given that we (want to) have this possibly for MySQL as well, what about having a generic `databases` option, which defines a common interface to implement for *any* database? I did something like this [a while ago](https://github.com/nixcloud/nixcloud-webservices/blob/d8b966f8d25c08e9445fa9a28ba850afc2ffcc2d/modules/web/database/default.nix), but without the `ensurePermissions` part (only owners can be set).

For example like this:

```nix
{
  databases.foo = {
    type = "mysql";
    owner = "someuser";
  };

  databases.bar = {
    type = "postgresql";
    schemaFile = "/path/to/foo.sql";
  };
}
```

Database creation then would be an extra systemd service, so units requiring `bar` could just order it after `database-bar.target` [for example](https://github.com/nixcloud/nixcloud-webservices/blob/d8b966f8d25c08e9445fa9a28ba850afc2ffcc2d/modules/web/database/default.nix#L231-L268). Using `requires = [ "database-bar.target" ];` then also ensures that if database/user creation fails the dependent service will also fail.

Of course, the model mentioned above does have some limitations, for example you can't have the same database name for both MySQL and PostgreSQL and I probably would separate user creation from database creation like you did here. Maybe something like `sql.databases` and `sql.users` or whatever.

Anyway, don't take this as a "you're wrong do it like this" thing, just random thoughts that sprung into my mind.
