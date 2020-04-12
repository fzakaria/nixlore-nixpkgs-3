From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Sun, 12 Apr 2020 01:19:01 +0000
Message-ID: <84803.c612547267@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-612547267
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5d583db5a236c346b9c47b1a35f7f1c1c7b3b933 is the commit that introduced this regression. cc @edolstra
```
builder for '/nix/store/r1y3apivhb1ppjljr412k7v2qw7c7wcx-nix-2.3.3.drv' failed with exit code 2                                         
error: build of '/nix/store/r1y3apivhb1ppjljr412k7v2qw7c7wcx-nix-2.3.3.drv' failed                                                      
5d583db5a236c346b9c47b1a35f7f1c1c7b3b933 is the first bad commit    
commit 5d583db5a236c346b9c47b1a35f7f1c1c7b3b933        
Author: Eelco Dolstra <edolstra@gmail.com>                                                                                              
Date:   Fri Apr 3 23:04:04 2020 +0200                                                                                                   
                                                                    
    Remove Nix 1.x                                           
                                                                                                                                        
 pkgs/tools/package-management/nix/default.nix | 39 +++++++--------------------
 pkgs/top-level/all-packages.nix               |  1 -               
 2 files changed, 10 insertions(+), 30 deletions(-)
bisect run success                     
```
