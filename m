From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.xxxx" failed: No such file or directory
Date: Wed, 23 Dec 2026 16:31:15 +0000
Message-ID: <606264.c8000345580@nixpkgs.nixlore.dev>
In-Reply-To: <606264@nixpkgs.nixlore.dev>
References: <606264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606264#issuecomment-8000345580
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a bug, but rather a configuration mistake on your part. The immich commits you pointed to are actually _fixing_ a bug that allowed your configuration to accidentally continue working.

I don't understand why you're setting ports to the database? Why not just use the default, since it's a unix socket? The problem here is that you're telling immich to connect to `/run/postgresql/.s.PGSQL.8022`, but postgres is not listening on that port.
You should set `services.immich.database.port = config.services.postgresql.settings.port;`, and the same thing for forgejo.

I honestly don't know why postgres is listening on port 8017, it might be something else outside of the snippet you showed. Look for anything setting `services.postgresql.settings.port`.
