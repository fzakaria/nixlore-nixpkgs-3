From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Fri, 03 Jan 2025 11:01:19 +0000
Message-ID: <83770.c2569049127@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-2569049127
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm updating jabref which runs a postgresql server in the new version. Due to this bug it seems I have to patch something.

Looking at the jabref code as of v5.15, I don't see anything that might try to start a PostgreSQL server. Do you have a WIP implementation and/or error message? If yes, can you please open a different issue, since I believe if jabref indeed is starting a PostgreSQL instance, we need to instead patch jabref to set a different Unix domain socket path.
