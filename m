From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Sun, 17 Mar 2019 11:06:31 +0000
Message-ID: <57677.c473655235@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-473655235
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli: Exactly that is the idea. Just checked the PHP source and they rely fully on `libpq` and there is no NIH implementation. So this also covers PHP unless of course someone uses `/tmp` as the hostname in `PDO`/`pg_connect`, but see the changelog entry.
