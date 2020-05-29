From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Fri, 29 May 2020 16:35:25 +0000
Message-ID: <73795.c636068678@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-636068678
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sauyon The `fonts.conf` file already contains `<dir prefix="xdg">fonts</dir>`, I guess the main issue is that the system fonts are not read.

But nix doesn't install fonts to `~/.local/share/fonts`, does it? I guess home-manager could link fonts into that directory by default, though I think it would make sense to have `<dir>~/.nix-profile/share/fonts</dir>` included by default for all systems.
