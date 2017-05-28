From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Sun, 28 May 2017 08:55:10 +0000
Message-ID: <25931.c304501561@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304501561
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Postgres uses `/var/db/postgres` on NixOS, so I suppose mysql should use `/var/db/mysql` on NixOS, too. The alternative is to move both databases to `/var/lib`, so that they remain consistent. I don't think that's worthwhile, though, and I'd rather use `/var/db` and not modify Postgres.
