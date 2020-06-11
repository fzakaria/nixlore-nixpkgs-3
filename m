From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss: make code immutable
Date: Thu, 11 Jun 2020 13:23:42 +0000
Message-ID: <55300.c642645182@nixpkgs.nixlore.dev>
In-Reply-To: <55300@nixpkgs.nixlore.dev>
References: <55300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55300#issuecomment-642645182
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse If you want to have a look, I posted it here: https://gist.github.com/dasJ/2c19e7dbde17daef11afd1ba0703c4a1

This used to be the upstream module, but I modified so heavily I couldn't just open a simple PR :/
Changes:
- Almost entirely served from the store (except locks, cache, and feed-icons which are writable)
- Dropped support for stuff I don't need like PostgreSQL and passwords stored in nix
- A lot less options where I don't see any point in changing them
- AppArmor support (just drop everything related to it, it uses our non-upstream AA module)
- Proper systemd sandboxing (rougly #87661)
- Uses our own MariaDB module
