From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: install manpages
Date: Wed, 29 Apr 2020 17:11:30 +0000
Message-ID: <86296.c621345067@nixpkgs.nixlore.dev>
In-Reply-To: <86296@nixpkgs.nixlore.dev>
References: <86296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86296#issuecomment-621345067
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: the multiple-output feature exists for a reason: https://nixos.org/nixpkgs/manual/#chap-multiple-output

I'm not 100% sure why the MANPATH isn't properly configured on `nix-shell`, you may want to file an issue here instead since a lot more packages are utilizing this pattern.

> The packages feh and vdr both use multiple outputs, as tmux did before this pull request; the manpages for feh are installed correctly and these for vdr are not.

Is it possible that `feh` is installed in your local profile or your system and that's why the man-pages are found?
