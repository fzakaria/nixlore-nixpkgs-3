From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] rPackages.RMariaDB, rPackages.RMySQL: Fix builds
Date: Fri, 01 Nov 2019 10:49:19 +0000
Message-ID: <72413.c548746425@nixpkgs.nixlore.dev>
In-Reply-To: <72413@nixpkgs.nixlore.dev>
References: <72413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72413#issuecomment-548746425
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although there are no binaries, I did test these packages using:

`nix run -I nixpkgs=$PATH_TO_NEW_NIXPKGS '(with import <nixpkgs> {}; rWrapper.override { packages = [ R rPackages.RMariaDB ]; })' -c R`

and then running (in that R session):
```R
library(RMariaDB)

con <- dbConnect(RMariaDB::MariaDB(),
                 host = "(my-mysql-host)",
                 user = "(myuser)",
                 db = "(some-schema)",
                 password = "(mypassword)")

dbListTables(con)

data <- dbGetQuery(con, "SELECT * FROM schema.table;")

dbDisconnect(con)
```
This worked. Although running a `SELECT` statement on a VIEW resulted in
```
Error in result_create(conn@ptr, statement, is_statement) : 
  Prepared statement needs to be re-prepared [1615]
```
But this error only occurred for `RMariaDB`.

Doing the same process but with `RMySQL` worked just fine. I suspect
this is a problem with the server I'm using, not with the compilation
of `RMariaDB`.
