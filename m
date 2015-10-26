From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-shell start bash
Date: Mon, 26 Oct 2015 06:01:47 +0000
Message-ID: <10619.c151034625@nixpkgs.nixlore.dev>
In-Reply-To: <10619@nixpkgs.nixlore.dev>
References: <10619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10619#issuecomment-151034625
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue belongs in the https://github.com/NixOS/nix repository.

nix-shell is coded to start bash or whatever you set as `NIX_BUILD_SHELL`. You can't use `NIX_BUILD_SHELL` to set to zsh because nix-shell uses flags which zsh doesn't support and also creates an rcfile which zsh won't understand.

I would like to work on a nix-shell which works with zsh.
