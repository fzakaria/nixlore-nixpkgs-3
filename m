From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nethack cannot open file perm
Date: Thu, 21 Jun 2018 04:13:02 +0000
Message-ID: <42272.c398970529@nixpkgs.nixlore.dev>
In-Reply-To: <42272@nixpkgs.nixlore.dev>
References: <42272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42272#issuecomment-398970529
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmiddend Thanks for the report; I was unfortunately not able to reproduce this issue. I used nixpkgs the latest master https://github.com/NixOS/nix/commit/b920b908578d68c7c80f1c1e89c42784693e18d5

```
$ nix-shell -I nixpkgs=/home/ryantm/p/nixpkgs -p nethack --run nethack                                                                                               
these paths will be fetched (3.54 MiB download, 15.08 MiB unpacked):                                                                                                                           
  /nix/store/1syzh6m9zfbmjwny3q74szx3i9a4q7nr-bash-interactive-4.4-p19-info                                                                                                                    
  /nix/store/30fscxjwkzdrkmaa9x02ynkk63xwaaad-bash-interactive-4.4-p19-dev                                                                                                                     
  /nix/store/khdmr34b3cih0s9l5bw7zyq1cdq5jk7g-bash-interactive-4.4-p19-man                                                                                                                     
  /nix/store/l9a6jki6difa8z684j0lx82inyjk57dw-bash-4.4-p19-man                                                                                                                                 
  /nix/store/ns477r8lqplyvwk64lahcvj78h3pwiz7-bash-4.4-p19-doc                                                                                                                                 
  /nix/store/v2nc0f10g1xw3h4zvs0l4zba93razf1w-nethack-3.6.1                                                                                                                                    
  /nix/store/v33if8knlqv86931izhcg7z5sbxgbg8w-bash-4.4-p19-info                                                                                                                                
  /nix/store/yb4i5afix6craf9kkq2zpb63s5adaidx-bash-interactive-4.4-p19-doc                                                                                                                     
copying path '/nix/store/ns477r8lqplyvwk64lahcvj78h3pwiz7-bash-4.4-p19-doc' from 'https://cache.nixos.org'...                                                                                  
copying path '/nix/store/yb4i5afix6craf9kkq2zpb63s5adaidx-bash-interactive-4.4-p19-doc' from 'https://cache.nixos.org'...                                                                      
copying path '/nix/store/v33if8knlqv86931izhcg7z5sbxgbg8w-bash-4.4-p19-info' from 'https://cache.nixos.org'...                                                                                 
copying path '/nix/store/l9a6jki6difa8z684j0lx82inyjk57dw-bash-4.4-p19-man' from 'https://cache.nixos.org'...                                                                                  
copying path '/nix/store/30fscxjwkzdrkmaa9x02ynkk63xwaaad-bash-interactive-4.4-p19-dev' from 'https://cache.nixos.org'...                                                                      
copying path '/nix/store/1syzh6m9zfbmjwny3q74szx3i9a4q7nr-bash-interactive-4.4-p19-info' from 'https://cache.nixos.org'...                                                                     
copying path '/nix/store/khdmr34b3cih0s9l5bw7zyq1cdq5jk7g-bash-interactive-4.4-p19-man' from 'https://cache.nixos.org'...                                                                      
copying path '/nix/store/v2nc0f10g1xw3h4zvs0l4zba93razf1w-nethack-3.6.1' from 'https://cache.nixos.org'...                                                                                     
Shall I pick a character's race, role, gender and alignment for you? [ynaq] q
```
From https://github.com/SLASHEM-Extended/SLASHEM-Extended/issues/18 it looks like maybe you have some lock file that you shouldn't. Is nethack running already somewhere else maybe?
