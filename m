From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Sun, 09 Sep 2018 21:10:56 +0000
Message-ID: <46208.c419745284@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-419745284
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to reproduce, I got a different issue:

```
$ nix-shell -I nixpkgs=/home/ryantm/p/nixpkgs -p pkgs.rPackages.RPostgres                                                                                                 
these derivations will be built:                                                                                                                                                               
  /nix/store/9f9s3shhccfwq02k0splzwmf4awzrs8i-r-RPostgres-1.0-4.drv                                                                                                                            
building '/nix/store/9f9s3shhccfwq02k0splzwmf4awzrs8i-r-RPostgres-1.0-4.drv'...                                                                                                                
unpacking sources                                                                                                                                                                              
unpacking source archive /nix/store/i0i46w7nvbvyxm7kpiacrfqwnp863j3y-RPostgres_1.0-4.tar.gz                                                                                                    
source root is RPostgres                                                                                                                                                                       
setting SOURCE_DATE_EPOCH to timestamp 1513785056 of file RPostgres/MD5                                                                                                                        
patching sources                                                                                                                                                                               
configuring                                                                                                                                                                                    
building                                                                                                                                                                                       
running tests                                                                                                                                                                                  
installing                                                                                                                                                                                     
* installing *source* package 'RPostgres' ...                                                                                                                                                  
** package 'RPostgres' successfully unpacked and MD5 sums checked                                                                                                                              
sh: ./configure: /bin/bash: bad interpreter: No such file or directory                                                                                                                         
ERROR: configuration failed for package 'RPostgres'                                                                                                                                            
* removing '/nix/store/1kcb2fipcp2jsdlj4wbk9p99ddv5r2rg-r-RPostgres-1.0-4/library/RPostgres'                                                                                                   
builder for '/nix/store/9f9s3shhccfwq02k0splzwmf4awzrs8i-r-RPostgres-1.0-4.drv' failed with exit code 1                                                                                        
error: build of '/nix/store/9f9s3shhccfwq02k0splzwmf4awzrs8i-r-RPostgres-1.0-4.drv' failed
```

cc @peti
