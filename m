From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package with attribute path nixpkgs.mysql-client.dev is incoherent on darwin
Date: Mon, 07 Dec 2026 13:49:53 +0000
Message-ID: <67144.c7484089542@nixpkgs.nixlore.dev>
In-Reply-To: <67144@nixpkgs.nixlore.dev>
References: <67144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67144#issuecomment-7484089542
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mariadb.client` no longer ships `mysql_config` or headers; those come from `mariadb-connector-c`, whose `mysql_config --libs` gives `-lmariadb` with `libmariadb` present in the referenced directory (checked on x86_64-linux; Hydra builds it on aarch64-darwin).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
