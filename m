From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd user services
Date: Thu, 06 Feb 2014 14:06:19 +0000
Message-ID: <1689.c34325404@nixpkgs.nixlore.dev>
In-Reply-To: <1689@nixpkgs.nixlore.dev>
References: <1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1689#issuecomment-34325404
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially we'd use the module system to define units and use that config to ultimately create a symlink tree that contains a bunch of unit files, plus an activation script to update relevant symlinks in the user's HOME and reload any needed targets, then have a simple tool like nixos-rebuild (that nixos-rebuild can hook into) to rebuild the tree + activation script and run the script.
