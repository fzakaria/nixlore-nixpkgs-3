From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Wed, 04 Oct 2017 19:56:00 +0000
Message-ID: <30048.c334271012@nixpkgs.nixlore.dev>
In-Reply-To: <30048@nixpkgs.nixlore.dev>
References: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048#issuecomment-334271012
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at those links it can be seen that the current version of gogs already does what we want: it writes the path that was used to launch it (rather than, say, `os.Executable()`, which effectively resolves symlinks). When I launched `gogs` installed with `nix-env`, it used a stable path `/home/user/.nix-profile/bin/gogs`.
