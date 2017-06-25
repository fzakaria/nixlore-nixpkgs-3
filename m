From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Sun, 25 Jun 2017 16:37:56 +0000
Message-ID: <26843.c310913227@nixpkgs.nixlore.dev>
In-Reply-To: <26843@nixpkgs.nixlore.dev>
References: <26843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26843#issuecomment-310913227
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't user user packages... single user system... everything global from configuration nix.
```
root@subi:~# cat /etc/nixos/useUnstable.sh                         
#!/usr/bin/env bash                                                

nix-channel --add https://nixos.org/channels/nixos-unstable nixos  
#nixos-rebuild switch --upgrade                                    

root@subi:~# /etc/nixos/useUnstable.sh                             
root@subi:~# nixos-rebuild switch --upgrade                        
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre109180.0d4431cfe9/nixexprs.tar.xz’...                                                                                                                                     
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre109180.0d4431cfe9/nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s]                                                                                                                                     
unpacking channels...                                              
building Nix...                                                    
building the system configuration...                               
updating GRUB 2 menu...                                            
activating the configuration...                                    
setting up /etc...                                                 
setting up tmpfiles                                                
root@subi:~# nox virtualbox                                        
Traceback (most recent call last):                                 
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/bin/.nox-wrapped", line 8, in <module>                                   
    from nox.search import main                                    
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/search.py", line 8, in <module>          
    from .cache import region                                      
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/cache.py", line 1, in <module>           
    from dogpile.cache import make_region                          
ModuleNotFoundError: No module named 'dogpile.cache'
```
