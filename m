From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.123200.0405 -> 2.2.128100.0627
Date: Sat, 07 Jul 2018 12:28:41 +0000
Message-ID: <42742.c403212248@nixpkgs.nixlore.dev>
In-Reply-To: <42742@nixpkgs.nixlore.dev>
References: <42742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42742#issuecomment-403212248
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher sorry, was on vacation, so missed this.

Thanks for your help and investigations! Though there are several drawbacks for this approach:
1. Closure size is now twice as large (667 Mb vs 342 Mb). Largest space-takers now:
```
danbst@station ~> du -s $(nix-store -qR ~/zoom-us-nix-profile-1-link/bin/zoom-us) | sort -k1nr                                                                                                                      
145360  /nix/store/hin017hi1y5fdqvwayzicpdrjikcwv87-qtwebengine-5.11.1
64980   /nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5
50520   /nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3
36636   /nix/store/frdhjbv90y5ihwzkm35x70m9r6wgsfc3-gtk+3-3.22.30
32228   /nix/store/34n5v385sghsv3zkrbzzw7y7zsq01z17-zoom-us-2.2.128200.0702
31360   /nix/store/yqbvbbi4ha1y79ljkcczw26irxd0ah0n-icu4c-59.1
30756   /nix/store/6swx68jxqvzziml0kk0wnb99hk39hdv5-qtbase-5.11.1
26668   /nix/store/83lrbvbmxrgv7iz49mgd42yvhi473xp6-glibc-2.27
22320   /nix/store/2q9i4vjql277npk1ni0yfj8xc348w1pi-systemd-238
12948   /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0
11692   /nix/store/bfsbwfhqiyi9lmq4kyymbnryg5vfjsfq-qtdeclarative-5.11.1
11312   /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29
```
Previously:
```
danbst@station ~> du -s $(nix-store -qR ~/.nix-profile/bin/zoom-us) | sort -k1nr                                                                                                                                    
242100  /nix/store/m5fiqmg3243i784p1b9xkhqld875fzc3-zoom-us-2.1.103753.0521                                                                                                                                        
26668   /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27                                                                                                                                                     
12948   /nix/store/dz0p1m05d956swc5h255ghnpl5cf312f-glib-2.56.0                                                                                                                                                    
```
2. The approach to use nixpkgs Qt had problems in past: see @ttuegel comment https://github.com/NixOS/nixpkgs/commit/bb99babc5a1c62edd012da5a1ad14cd3fe1abf0a . Please, add yourself as maintainer if you'd like to support nixpkgs Qt bundle for Zoom.
