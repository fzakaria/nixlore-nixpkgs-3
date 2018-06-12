From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Tue, 12 Jun 2018 00:42:15 +0000
Message-ID: <40165.c396429867@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-396429867
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-channel --update` (even though I have no channels; I just use the main nixos channel under root). It created a symlink at `~/.nix-defexpr/channels` (pointing to `/nix/var/nix/profile/per-user/$USER/channels`, where there is symlink to a blank `manifest.nix`).

This was enough to stop the warning, and seems to be the "proper" setup for a user subscribed to no channels.

My system is several nixos releases old, so having to manually do something to adjust my home dir is fine, though it took me a while to think of trying that. Perhaps the warning message could suggest this fix if the missing NIX_PATH entry being ignored is ~/.nix-defexpr/channels?
