From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: auto patch wheels with manylinux RPATH
Date: Thu, 23 Jul 2020 07:27:10 +0000
Message-ID: <78441.c662858936@nixpkgs.nixlore.dev>
In-Reply-To: <78441@nixpkgs.nixlore.dev>
References: <78441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78441#issuecomment-662858936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a nice idea but I don't think it belongs in Nixpkgs, mostly because of limitations. E.g., while you may patch binaries, wheels that have other non-Python dependencies that are not part of the `manylinux` standard, will still fail. Also, building from source won't work either. Thus I think this is best kept in a separate project.
