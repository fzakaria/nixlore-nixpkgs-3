From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysql: 2.3.4 -> 3.0.3
Date: Sat, 12 May 2018 21:43:29 +0000
Message-ID: <37510.c388585178@nixpkgs.nixlore.dev>
In-Reply-To: <37510@nixpkgs.nixlore.dev>
References: <37510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37510#issuecomment-388585178
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer could you explain to me why this was closed?

As mysql-connector 2.3.4 hardcodes its `MYSQL_CLIENT_VERSION` it reports to `5.5.1`, this breaks using `utf8mb4` (what is known as regular utf8 for everybody else, `utf8` in mysql actually can't store 4 bytes) from php applications, at least with wordpress.

It seems like newer versions report something newer as well, which would fix that.

This currently results in e.g. all emoji being mangled into `????` when storing them in the database.
