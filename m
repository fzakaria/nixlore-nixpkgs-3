From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Tue, 08 Dec 2020 04:49:28 +0000
Message-ID: <61580.c740373311@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-740373311
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't like that libpq is tied to the entirety of the postgresql database. You may not need the server or client, while software you use may need libpq to connect to postgres. This shouldn't require installing the entirety of postgresq for one, nor should building software that need postgres require systemd be built for cross compile targets like armv7 musl.
