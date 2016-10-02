From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh-syntax-highlighting: init at 0.4.1
Date: Sun, 02 Oct 2016 22:58:46 +0000
Message-ID: <19179.c251002159@nixpkgs.nixlore.dev>
In-Reply-To: <19179@nixpkgs.nixlore.dev>
References: <19179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19179#issuecomment-251002159
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@loskutov You could add a new configuration option to  `nixpkgs/nixos/modules/programs/zsh/zsh.nix` that would automatically add that line at the end of the `interactiveShellInit`. 

somewhere in [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/zsh/zsh.nix#L103-L124) you could add something like

``` nix
${optionalString (cfg.syntaxHighlighting) "source /run/current-system/sw/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"}
```

and add the appropriate `mkOption`.
