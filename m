From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Sat, 12 Aug 2017 19:14:26 +0000
Message-ID: <24314.c322000330@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-322000330
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! So this feature depends on the NixOS module for fish, which is only active when `programs.fish.enable = true;` is set in your `configuration.nix`. You don't have to use `fish` as your login shell, but fish support for NixOS has to be enabled for this to work, because that's what produces `/etc/fish/nixos-env-preinit.fish`. 

The reason is that the Nix environment has to be sourced from the `set-environment` file which NixOS produces for each generation of the system-- it doesn't have a single, stable location; it lives in the Nix store. Part of the purpose of `/etc/fish/nixos-preinit-env.fish` is to have a stable path which can be sourced, as well as to contain the logic for sourcing the `set-environment` file (which is a `sh` script, thus the `fenv` wrapping).

However, the good news the `pass` package already installs its completions to the right place, so as soon as you set `programs.fish.enable = true;`, you'll get the completions you want:

```
> string replace ' ' '\n' $fish_complete_path |grep vendor_completions.d                                        
/home/pxc/.nix-profile/share/fish/vendor_completions.d
/nix/var/nix/profiles/default/share/fish/vendor_completions.d
/run/current-system/sw/share/fish/vendor_completions.d
/nix/store/n4vzxw57hp4xiff8hqh538jnfpz3zi51-fish-2.6.0/share/fish/vendor_completions.d


> ls /run/current-system/sw/share/fish/vendor_completions.d/                                                      
docker.fish  pass.fish

> pass                                                                                                            
cp                                            (Command: copy existing password) 
edit                                 (Command: edit password using text editor)
find              (Command: find a password file or directory matching pattern)
generate                                       (Command: generate new password)
…and 31 more rows
```
