From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: do not strip regular files from install dir
Date: Wed, 24 Sep 2014 12:34:37 +0000
Message-ID: <4255.c56662749@nixpkgs.nixlore.dev>
In-Reply-To: <4255@nixpkgs.nixlore.dev>
References: <4255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4255#issuecomment-56662749
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenJDK has `src.zip`:
```
$ nix-build '<nixpkgs>' -A openjdk
$ ll ./result/lib/openjdk/
total 22268                                                                                                                                                                                   
-r--r--r-- 1 root root     1503 Jan  1  1970 ASSEMBLY_EXCEPTION                                                                                                                               
dr-xr-xr-x 2 root root     4096 Jan  1  1970 bin                                                                                                                                              
dr-xr-xr-x 3 root root     4096 Jan  1  1970 jre                                                                                                                                              
dr-xr-xr-x 3 root root     4096 Jan  1  1970 lib                                                                                                                                              
-r--r--r-- 1 root root    19263 Jan  1  1970 LICENSE                                                                                                                                          
-r--r--r-- 1 root root       80 Jan  1  1970 release                                                                                                                                          
-r--r--r-- 1 root root 22578529 Jan  1  1970 src.zip                                                                                                                                          
-r--r--r-- 1 root root   172252 Jan  1  1970 THIRD_PARTY_README
```
The OracleJDK Nix expression should follow the same layout.
