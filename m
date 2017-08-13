From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin is outdated, how to update it?
Date: Sun, 13 Aug 2017 08:58:21 +0000
Message-ID: <28225.c322030287@nixpkgs.nixlore.dev>
In-Reply-To: <28225@nixpkgs.nixlore.dev>
References: <28225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28225#issuecomment-322030287
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking into `pkgs/applications/networking/browsers/firefox-bin/`, I found update.nix but I have no idea how to use it.

Apparently the script is made available through the `passthru` attribute of each firefox version.
So I guess you might be able to run it with `nix-build -A nixos.firefox-devedition-bin-unwrapped.updateScript`
