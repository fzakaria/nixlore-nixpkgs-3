From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2017-10-18 -> 2017-11-10, make-disk-image: do not fake time for cptofs
Date: Sat, 11 Nov 2017 20:43:48 +0000
Message-ID: <31537.c343692924@nixpkgs.nixlore.dev>
In-Reply-To: <31537@nixpkgs.nixlore.dev>
References: <31537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31537#issuecomment-343692924
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good guess! Note that now the files other than those in the `/nix/store` have recent times:
```
   Date      Time    Attr         Size   Compressed  Name                                                                                                                                                                           
------------------- ----- ------------ ------------  ------------------------                                                                                                                                                       
1970-01-01 00:00:01 D....                            lost+found                                                                                                                                                                     
2017-11-11 20:30:10 D....                            bin                                                                                                                                                                            
2017-11-11 20:29:45 D....                            dev                                                                                                                                                                            
2017-11-11 20:30:26 D....                            etc                                                                                                                                                                            
2017-11-11 20:29:45 D....                            home                                                                                                                                                                           
2017-11-11 20:29:45 D....                            nix                                                                                                                                                                            
2017-11-11 20:29:45 D....                            proc                                                                                                                                                                           
2017-11-11 20:30:10 D....                            root                                                                                                                                                                           
2017-11-11 20:30:26 D....                            run                                                                                                                                                                            
2017-11-11 20:29:45 D....                            sys
2017-11-11 20:30:27 D....                            tmp
2017-11-11 20:29:45 D....                            var
2017-11-11 20:30:26 D....                            boot
2017-11-11 20:30:10 .....           65         4096  bin/sh
2017-11-11 20:30:10 .....            0            0  etc/NIXOS
2017-11-11 20:30:26 D....                            etc/nixos
2017-11-11 20:30:02 D....                            nix/store
2017-11-11 20:29:45 D....                            nix/var
1970-01-01 00:00:01 D....                            nix/store/p7i8r2icyrdd21gpy7ljbxqdxaz7mv03-unit-serial-getty-.service
1970-01-01 00:00:01 D....                            nix/store/bx6nz9yxm99gli10280l7apy5dkc3vh1-bzip2-1.0.6.0.1-man
1970-01-01 00:00:01 D....                            nix/store/i9xmmmsxhk4rpmc3flvk00jdwyjf9fyf-nixos-system-unnamed-18.03.git.b888ee7
```
I'm going to remove `faketime` then.
