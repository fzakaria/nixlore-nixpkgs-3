From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25Macport does not register as an OS X app on OS X
Date: Sun, 12 Mar 2017 17:21:49 +0000
Message-ID: <20514.c285959384@nixpkgs.nixlore.dev>
In-Reply-To: <20514@nixpkgs.nixlore.dev>
References: <20514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20514#issuecomment-285959384
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis I do the following to use the macport instead of default:
```
(let                                                                                                                                                                                                                                                                             
   customEmacs = pkgs.emacsPackagesNg.override (super: self: {                                                                                                                                                                                                                   
     emacs = pkgs.emacs25Macport;                                                                                                                                                                                                                                                
   });                                                                                                                                                                                                                                                                           
 in                                                                                                                                                                                                                                                                              
   customEmacs.emacsWithPackages (epkgs: (with epkgs.melpaPackages; [...])))                                                                                                                                                                                                                                                                
```
And re: ~/.nix-profile/Applications, the problem is that there is no Emacs.app even there. I run a command like https://nixos.org/wiki/Nix_on_OS_X#Configuration to put the apps in Spotlight-friendly locations.

I think I found the underlying emacsWithPackages problem and reported it as #22893, but it seems @TikhonJelvis and @lancelet are running into something else (unless they’ve similarly configured emacsWithPackages).
