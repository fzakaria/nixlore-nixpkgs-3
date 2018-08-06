From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins: expose mkDerivation for creating a TMUX plugins
Date: Mon, 06 Aug 2018 18:59:56 +0000
Message-ID: <44560.c410816863@nixpkgs.nixlore.dev>
In-Reply-To: <44560@nixpkgs.nixlore.dev>
References: <44560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44560#issuecomment-410816863
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think an easier and better solution is to just expose that function in `pkgs/misc/tmux-plugins/default.nix`, such that people can build their plugins via `pkgs.tmuxPlugins.buildTmuxPlugin` or maybe better yet, `mkDerivation` instead of `buildTmuxPlugin`, as it's done with Haskell (better because `pkgs.tmuxPlugins.buildTmuxPlugin` is a bit redundant, and as a convention).
