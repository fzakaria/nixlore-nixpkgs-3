From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sun, 28 Nov 2021 16:09:23 +0000
Message-ID: <62832.c981110524@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-981110524
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> @nh2 asked me to contribute what I use:
> 
> This is in the `shell.nix` in my config repo:
> 
> ```
>   shellHook = ''
>     rebuild () {
>       sudo nixos-rebuild -I "nixpkgs=${sources.nixpkgs}" $@
>     }
>   '';
> ```
what functions return a set accepted as an entry in `sources` set? This is why it sucks that nix doesn't have a type system. I find the docs difficult to navigate so I have to ask. And what is the advantage over just storing a reference as a reference to the tar archive on github and using that in `"nixpkgs=${nixpkgsGitHubArchiveUrl}"`?
> 
> And this is in my aliases file:
> 
> ```
> rebuild () {
>   cd ~/src/nix-depot && sudo echo "getting sudo early" && nix-shell --run "rebuild $@"
> }
> ```
