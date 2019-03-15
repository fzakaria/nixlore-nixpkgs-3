From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 15 Mar 2019 12:02:45 +0000
Message-ID: <56720.c473260039@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-473260039
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig very neat! I'm glad to see another way to approach the problem.

I think it would be great to have consistent syntax for creating databases and users so ultimately we could do something like:

```
type = "mysql"; # or postgresql"
# ...
services."${type}" = {
  ensureDatabases = [ "db-for-my-service" ];
  ensureUsers = [ { name = "service-user"; ensurePermissions = "db-for-my-service.*" = "SELECT, INSERT, UPDATE, etc..."; } ];
};
```

The problem so far being that I don't think it is an easy thing to do to make a consistent syntax between mysql and pgsql for granting access to all tables in a database? There was some discussion between @florianjacob and myself in https://github.com/NixOS/nixpkgs/issues/50403#issuecomment-472606337 (though I think I've since decided the "with grant option" might not really be appropriate as I think these ensureUsers+ensureDatabases options are moreso for provisioning databases for services, less for provisioning regular users...).

Any thoughts on a consistent syntax?
