From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh auto-completion for packages in environment not working
Date: Mon, 02 Dec 2019 00:20:45 +0000
Message-ID: <27587.c560179712@nixpkgs.nixlore.dev>
In-Reply-To: <27587@nixpkgs.nixlore.dev>
References: <27587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27587#issuecomment-560179712
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This Issue is still an issue for me, I'm hot fixing this using : 
```nix
home-manager.users.mainUser.home.file.".zshrc".text = ''
  # a fix for https://github.com/NixOS/nixpkgs/issues/27587
  autoload -U compinit && compinit
'';
```
