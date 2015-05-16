From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Sat, 16 May 2015 15:37:27 +0000
Message-ID: <7810.c102640192@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-102640192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I looked on ncurses, and it confused me that the links have such a strange date. I thought it impossible, as nix is supposed to normalize them AFAIK, but even after `--check` I get the same:

```
$ ls -l ./result/lib
total 1852
-r--r--r-- 35 root root     18 Jan  1  1970 libcurses.so
-r--r--r-- 35 root root     18 Jan  1  1970 libcursesw.so
lrwxrwxrwx 33 root root     10 May 15  2012 libform.a -> libformw.a
-r--r--r-- 33 root root     15 Jan  1  1970 libform.so
-r--r--r--  2 root root 135124 Jan  1  1970 libformw.a
lrwxrwxrwx 64 root root     13 May 15  2012 libformw.so -> libformw.so.5
lrwxrwxrwx 32 root root     15 May 15  2012 libformw.so.5 -> libformw.so.5.9
-r-xr-xr-x  2 root root  79968 Jan  1  1970 libformw.so.5.9
lrwxrwxrwx 33 root root     10 May 15  2012 libmenu.a -> libmenuw.a
-r--r--r-- 33 root root     15 Jan  1  1970 libmenu.so
-r--r--r--  2 root root  69062 Jan  1  1970 libmenuw.a
lrwxrwxrwx 64 root root     13 May 15  2012 libmenuw.so -> libmenuw.so.5
lrwxrwxrwx 32 root root     15 May 15  2012 libmenuw.so.5 -> libmenuw.so.5.9
-r-xr-xr-x  2 root root  38273 Jan  1  1970 libmenuw.so.5.9
lrwxrwxrwx 33 root root     13 May 15  2012 libncurses.a -> libncursesw.a
lrwxrwxrwx  2 root root     15 Jan  1  1970 libncurses++.a -> libncurses++w.a
-r--r--r-- 35 root root     18 Jan  1  1970 libncurses.so                                                                                        
-r--r--r--  2 root root 167678 Jan  1  1970 libncurses++w.a                                                                                      
-r--r--r--  2 root root 811852 Jan  1  1970 libncursesw.a                                                                                        
lrwxrwxrwx 64 root root     16 May 15  2012 libncursesw.so -> libncursesw.so.5                                                                   
lrwxrwxrwx 32 root root     18 May 15  2012 libncursesw.so.5 -> libncursesw.so.5.9                                                               
-r-xr-xr-x  2 root root 456146 Jan  1  1970 libncursesw.so.5.9                                                                                   
lrwxrwxrwx 33 root root     11 May 15  2012 libpanel.a -> libpanelw.a                                                                            
-r--r--r-- 33 root root     16 Jan  1  1970 libpanel.so                                                                                          
-r--r--r-- 10 root root  27426 Jan  1  1970 libpanelw.a                                                                                          
lrwxrwxrwx 64 root root     14 May 15  2012 libpanelw.so -> libpanelw.so.5                                                                       
lrwxrwxrwx 32 root root     16 May 15  2012 libpanelw.so.5 -> libpanelw.so.5.9                                                                   
-r-xr-xr-x  2 root root  14100 Jan  1  1970 libpanelw.so.5.9                                                                                     
dr-xr-xr-x  1 root root    186 Jan  1  1970 pkgconfig                                                                                            
lrwxrwxrwx 33 root root     17 May 15  2012 terminfo -> ../share/terminfo
```
