From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Fri, 03 Jan 2025 10:38:11 +0000
Message-ID: <83770.c2569020737@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-2569020737
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still need to create this path manually? It's really unfortunate that one must write a mutable change in order to get a postgresql functioning as one expects.

That path is only used for the Unix domain sockets, so if you start with `-c unix_socket_directories=` (or wrapped via `-o '-c unix_socket_directories='` for `pg_ctl`), the directory is not needed and PostgreSQL shouldn't try to create it.
