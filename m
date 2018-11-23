From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Fri, 23 Nov 2018 03:49:55 +0000
Message-ID: <50925.c441151642@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-441151642
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work pretty much.

```
python3.overrideAttrs(old: {
              configureFlags = old.configureFlags ++ ["--disable-ipv6"];
              CONFIG_SITE = writeScript "config.site" ''                                                                                           
                ac_cv_file__dev_ptmx=no                                                                                                            
               ac_cv_file__dev_ptc=no                                                                                                             
             '';
             });
```
