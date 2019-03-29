From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Fri, 29 Mar 2019 18:59:59 +0000
Message-ID: <57677.c478113312@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-478113312
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just see it as regression - previously it was possible to do `pg_ctl -D ... start` and `psql`, but now you have specify socket directory both for server and client. It was useful...

Probably the best approach would be to patch postgres server to create socket in `unix_socket_dir`, and if it is not set, then create in `/run/user/$(id -u)`, and if it doesn't exist, then use `/run/postgresql`. And implement same search logic for `psql` - first search in host argument/PGHOST, and if not specified, then in `/run/user/$(id -u)`, if not found then search in `/run/postgresql`. This would still require Nix to allow `/run` directory and require setup hook for postgresql, to make things flawless.
