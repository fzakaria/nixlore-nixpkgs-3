From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-zsh-completions only works when installed in the profile
Date: Tue, 30 Jan 2018 14:07:26 +0000
Message-ID: <34333.c361603324@nixpkgs.nixlore.dev>
In-Reply-To: <34333@nixpkgs.nixlore.dev>
References: <34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34333#issuecomment-361603324
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's your `$fpath`? It should contain `/run/current-system/sw/share/zsh/site-functions`, if not the completion scripts won't be loaded when it's installed from the system. Though it's weird since the `fpath` should be setup correctly by default.

As an aside, you shouldn't need to include `nix-zsh-completions` manually as it's added by default when `programs.zsh.enable` is true.
