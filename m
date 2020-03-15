From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: Error first init mysql databases
Date: Sun, 15 Mar 2020 12:34:42 +0000
Message-ID: <82428.c599204574@nixpkgs.nixlore.dev>
In-Reply-To: <82428@nixpkgs.nixlore.dev>
References: <82428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82428#issuecomment-599204574
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the initial idea of having a server without the client binaries? Closure size reduction?
In that case pulling in the client anyways in a separate derivation doesn't make much sense.

I understand we want to have a separate client without pulling in server components (and we have that for mariadb), but I having the server without client isn't much of use.

There's usually enough storage space on the database server to also ship the client binaries, and they are needed for most options in the mysql module, as well as for local administration / backups anyways.

I'm pretty much for removing the `withoutClient` argument. It causes a lot of confusion when uses for arguable benefit.
