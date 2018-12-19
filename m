From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add dotfiles to the nix store?
Date: Wed, 19 Dec 2018 04:46:20 +0000
Message-ID: <52514.c448468121@nixpkgs.nixlore.dev>
In-Reply-To: <52514@nixpkgs.nixlore.dev>
References: <52514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52514#issuecomment-448468121
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that nix by default names the derivation in /nix/store after the original file, but that name isn't allowed to start with a dot. You can do it by giving it an explicit name:

```
nix-repl> builtins.path { name = "dotfile"; path = ./.dotfile; } 
"/nix/store/hb34vrs893i8hlry013jnni7jdmvz2g5-dotfile"
```
