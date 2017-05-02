From: "neilvyas" <neilvyas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: pip collision
Date: Tue, 02 May 2017 01:39:00 +0000
Message-ID: <19327.c298476517@nixpkgs.nixlore.dev>
In-Reply-To: <19327@nixpkgs.nixlore.dev>
References: <19327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19327#issuecomment-298476517
X-GitHub-Login: neilvyas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's worth noting that running inside `nix-shell` works just fine and I can use `python27Packages`, the `nixpkgs` attribute:
```sh
dotfiles* new-nix-config nix-shell -p python -p python27Packages.pip                                                                                                                                                                                                                                                                                                    (1) 

[nix-shell:~/dotfiles]$ pip

Usage:   
  pip <command> [options]

 <options follow>

[nix-shell:~/dotfiles]$ 
```
