From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: crash on some instructions involving openblas
Date: Sat, 03 Mar 2018 01:39:07 +0000
Message-ID: <36235.c370104841@nixpkgs.nixlore.dev>
In-Reply-To: <36235@nixpkgs.nixlore.dev>
References: <36235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36235#issuecomment-370104841
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Procedural: as it is `SIGILL`, please specify the CPU model.

Looks like the Sage build system had the idea to use `-march=native` somewhere… I.e. the local build could work.

I wonder how feasible it is to find _where_ Sage does it — the Sage derivation is allowed to rebuild a lot of dependencies because it is just too much pain to make it use the system versions.
