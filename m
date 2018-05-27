From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sqlite{,-analyzer}: use the same src (#40945)"
Date: Sun, 27 May 2018 09:09:32 +0000
Message-ID: <41128.c392316732@nixpkgs.nixlore.dev>
In-Reply-To: <41128@nixpkgs.nixlore.dev>
References: <41128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41128#issuecomment-392316732
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.sqlite.org/download.html , `sqlite-src` is a copy of the raw source tree, `sqlite-autoconf` and `sqlite-amalgamation` contain a pre-processed source that essentially puts everything into a single big `.c` file, which results in better runtime performance (see https://www.sqlite.org/amalgamation.html). But it looks like `sqlite_analyzer` cannot be build from the "amalgamated" source, so besides the issues with `nix`, we lose that performance gain if we build everything from the raw source tree.

cc @yegortimoshenko
