From: "claudiofreitas" <claudiofreitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.xxxx" failed: No such file or directory
Date: Thu, 31 Dec 2026 13:11:28 +0000
Message-ID: <606264.c8254913747@nixpkgs.nixlore.dev>
In-Reply-To: <606264@nixpkgs.nixlore.dev>
References: <606264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606264#issuecomment-8254913747
X-GitHub-Login: claudiofreitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay on the answer. Ohh I see!
Initially I understood that the option was to make postgresql use that port, but now I understood that it is supposed to point to the port that was already decided by either postgre automatic configuration or if I set it up somewhere else.

> You should set services.immich.database.port = config.services.postgresql.settings.port;

I did your suggestion and it solved my issue completely.
Thank you so much!
