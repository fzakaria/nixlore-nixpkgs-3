From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 15:59:57 +0000
Message-ID: <71300.c559148114@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559148114
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, /run/current-system/sw/share/terminfo is in TERMINFO_DIRS. And alacritty files are there

Yes, but my guess is that unibilium looks at each path sequentially and if a path is invalid it fails totally and doesn't continue.

In your example with the container, the first path (`/root/.nix-profile/share/terminfo`) is invalid (the directory doesn't exist).
