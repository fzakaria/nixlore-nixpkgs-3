From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Tue, 03 Mar 2020 22:27:55 +0000
Message-ID: <80609.c594203803@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-594203803
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `mssql` is at least reasonably configurable to separate mutable state from binaries:
- https://docs.microsoft.com/en-us/sql/linux/sql-server-linux-configure-mssql-conf?view=sql-server-ver15#mssql-conf-format
- https://docs.microsoft.com/en-us/sql/linux/sql-server-linux-configure-environment-variables?view=sql-server-ver15

I assume that if properly configured mutable state and immutable binaries+config can be achieved. A `systemd` service configured via a NixOS module would be a very nice addition to this PR... :smile:
