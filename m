From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line in nix-shell
Date: Tue, 16 Jun 2020 16:10:45 +0000
Message-ID: <82732.c644862169@nixpkgs.nixlore.dev>
In-Reply-To: <82732@nixpkgs.nixlore.dev>
References: <82732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82732#issuecomment-644862169
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue, and figured out it's because of this: https://github.com/postgres/postgres/blob/eab6e460e00d61e5aae95298a0fe8c79a1653184/src/port/path.c#L514-L537

postgres assumes that all the share files and such are relative to the installation location, and it uses the binary name to find that path. We could patch in a `goto no_match;` to make it always use the absolute path, which would do away with the need to link in all the directories.
