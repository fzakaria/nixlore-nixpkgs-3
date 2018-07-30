From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Mon, 30 Jul 2018 05:40:46 +0000
Message-ID: <40165.c408752680@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-408752680
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 That works, but I went with letting `nix-channel --update` to avoid potential problems down the road. It seems nix wants the user channels folder to be a symlink to stuff it manages under `/nix/var/nix/` (or equivalent on non-Nixos setups). If I later do want a user-level channel subscription, the nix command to set that up is probably expecting to do some work under `/nix/var/nix/` and then overwrite a symlink, which could fail if the symlink is actually a real folder.
