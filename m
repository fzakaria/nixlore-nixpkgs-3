From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add x11 service for unclutter
Date: Tue, 10 Mar 2015 16:12:01 +0000
Message-ID: <6724.c78087407@nixpkgs.nixlore.dev>
In-Reply-To: <6724@nixpkgs.nixlore.dev>
References: <6724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6724#issuecomment-78087407
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, to me it seems exactly as correct to have this as a service as it does to have redshift as a service (and redshift is already a service) - in both cases, it's a background process that you want running exactly whenever you have an active X session.

Clearly, it could be started in a number of ways, but none of them is quite as general. xdg autostart I believe requires a desktop manager, which I don't currently use. `displayManager.sessionCommands` presumably doesn't work if you turn off the display manager and run `startx` directly (which I've done in the past). Adding a line to `~/.bashrc` won't work if you change your shell to zsh, and so on.

That said I'm not super attached to it, if you really don't want to take the patch that's fine.
