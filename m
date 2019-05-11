From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 11 May 2019 07:36:51 +0000
Message-ID: <60788.c491488335@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491488335
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idiomatic behaviour you mention in nixos modules comes with many problems itself. See [#56265 (comment)](https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267738399) for a brief discussion on why adding a `dataDir` is inconvenient.

Left a short comment on that issue about that.

> Is there any reason using a symlink for your first point wouldn't work?

A symlink would work fine, but I don't think it addresses any of the issues.

* You would still have to have a service unit with specific permissions to create that symlink. This service already has a setup unit `mastodon-init-dirs` that creates all necessary state which could create such a symlink as well but that would be kind of strange if you pass a path into the configuration just to have it symlinked to when you could just use it directly.

* You would also still have to _know_ the magic strings to know where data is stored for different services, which can change under the hood. Iff there was something like a known state dir table similar to the known user id tabel in the Nix path, this point could be mitigated, but it still leaves the first point.
