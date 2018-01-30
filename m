From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-zsh-completions only works when installed in the profile
Date: Tue, 30 Jan 2018 17:20:10 +0000
Message-ID: <34333.c361666952@nixpkgs.nixlore.dev>
In-Reply-To: <34333@nixpkgs.nixlore.dev>
References: <34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34333#issuecomment-361666952
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you've set `programs.zsh.enableCompletion` to false, just delete the line (it defaults to true) and you should be fine.

Edit: `enableCompletion` turns on linking for `share/zsh` which I'm guessing is ignored in ~system~ user profiles (have been wondering how that worked, so good to know). That should explain the behavior you're seeing.
