From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question(newbie): how do I set an environment variable in nix-shell for rust packages?
Date: Thu, 08 Mar 2018 22:06:08 +0000
Message-ID: <36542.c371640777@nixpkgs.nixlore.dev>
In-Reply-To: <36542@nixpkgs.nixlore.dev>
References: <36542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36542#issuecomment-371640777
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bingo for `LIBRARY_PATH` but `PKG_CONFIG_PATH` seems to be getting overwritten somewhere else


```
[nix-shell:/home/garrett/code/novault]$ echo $PKG_CONFIG_PATH                                                                                                                                                     
/etc/profiles/per-user/root/lib/pkgconfig:/root/.nix-profile/lib/pkgconfig:/nix/var/nix/profiles/default/lib/pkgconfig:/run/current-system/sw/lib/pkgconfig                                                       
                                                                                                                                                                                                                  
[nix-shell:/home/garrett/code/novault]$ echo $LIBRARY_PATH                                                                                                                                                        
/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5/lib:/nix/store/i1crb8j84rsp04ycbw0c4k6q8211nsi5-libXtst-1.2.3/lib  
```
