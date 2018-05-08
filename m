From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Tue, 08 May 2018 19:17:13 +0000
Message-ID: <40165.c387512180@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-387512180
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could:

1. Enhance Nix to expand the tilde in channel expressions, so adding `"~/.nix-defexpr/channels"` to `nix.nixPath` would work and fix the original reporter's problem.
2. Change the profile script to create a `~/.nix-defexpr/channels` -> `/var/empty` symlink when the user doesn't have any channels, to get rid of the warning I posted.
