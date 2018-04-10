From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Tue, 10 Apr 2018 00:31:46 +0000
Message-ID: <38369.c379935922@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-379935922
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found the problem.

In my `shell.nix` I'm also bringing in `psycopg2` which propagates the `postgresql-9.6.6` dependency. Because for some reason `psycopg2` was ahead of my custom package environment, then `postgresql-9.6.6` binaries was placed ahead of it in the `$PATH`.

By removing `psycopg2`, it ended up working.

I found another issue discussing this problem of collisions between `psycopg2` and postgresql. https://github.com/NixOS/nixpkgs/issues/22311

I think 2 things should happen. `psycopg2` shouldn't need the binaries, only the libraries that it binds to. (It currently propagates the entire thing).

Secondly, is there a way to make psycopg2 to use my custom postgresql environment?

@FRidh
