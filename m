From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Tue, 03 Mar 2020 22:37:09 +0000
Message-ID: <80609.c594207313@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-594207313
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xavierzwirtz from your earlier posts I was under the impression `mssql` was putting binaries and/or config into `/var/opt/mssql` but after going through your posts again it is possible I have misinterpreted this. Though to your point about a more idiomatic place the preference is always to store mutable state in something like `/var/lib/mssql`, logs in `/var/logs/mssql`, etc... as a default. On top of locations we can look at running this as a non `root` user, and applying some security features of `systemd` on top of it.
