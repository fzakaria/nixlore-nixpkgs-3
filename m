From: "TealG" <TealG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 7.1.4.1529 -> 7.1.8.3036-r0
Date: Thu, 22 Mar 2018 21:06:46 +0000
Message-ID: <37655.c375457628@nixpkgs.nixlore.dev>
In-Reply-To: <37655@nixpkgs.nixlore.dev>
References: <37655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37655#issuecomment-375457628
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hangs here:
```
mmap2(NULL, 208896, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xdff67000                                                                      
mmap2(NULL, 6295552, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xdf966000                                                                     
mmap2(NULL, 6295552, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xdf365000                                                                     
munmap(0xdf966000, 6295552)             = 0                                                                                                                   
munmap(0xdff67000, 208896)              = 0                                                                                                                   
mmap2(NULL, 262144, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xdff5a000                                                                      
futex(0x8992e50, FUTEX_WAIT_PRIVATE, 2, NULL

^C) = ? ERESTARTSYS (To be restarted if SA_RESTART is set)                                                        
```
