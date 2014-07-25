From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tramp sudo does not work
Date: Fri, 25 Jul 2014 11:30:35 +0000
Message-ID: <3368.c50137576@nixpkgs.nixlore.dev>
In-Reply-To: <3368@nixpkgs.nixlore.dev>
References: <3368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3368#issuecomment-50137576
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this line in `configuration.nix`, I managed to make tramp + sudo work even without the workaround:

``` nix
programs.bash.promptInit = "PS1=\"# \"";
```

I think that the bash prompt defined by nixos is not supported by Emacs by default. I see two possible solutions:
1. change nixos default prompt to make it match what Emacs accepts (I think Emacs accepts a fair range of prompts so this is my preferred solution)
2. change Emacs configuration to add nixos default bash prompt to the `tramp-shell-prompt-pattern`
