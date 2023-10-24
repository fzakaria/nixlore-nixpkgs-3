From: "mirrorwitch" <mirrorwitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allow services.mingetty.autologinUser to only work on certain ttys
Date: Tue, 24 Oct 2023 09:07:19 +0000
Message-ID: <81552.c1776816719@nixpkgs.nixlore.dev>
In-Reply-To: <81552@nixpkgs.nixlore.dev>
References: <81552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81552#issuecomment-1776816719
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke my NixOS in a way that I couldn't roll back due to using `system.getty.autologinUser`, so I'll advance that single-VT autologin should be the default, as resilience against clumsy people like me.

What I did is, I misconfigured home-manager in a way that made my user's login shell unusable.  Because `autologinUser` will log that user into every VT, there was no way to get a shell to fix it, and because home-manager is outside the scope of system-wide rollbacks, that wouldn't help either.  I had to boot a rescue system and fix the home-manager files manually.

In general having VTs you can log in as root is a safeguard against misconfigurations of the autologged user.
