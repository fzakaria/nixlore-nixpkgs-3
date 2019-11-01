From: "commando-crypto" <commando-crypto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop starts and just displays "Riot is misconfigured"
Date: Fri, 01 Nov 2019 18:39:16 +0000
Message-ID: <64543.c548904095@nixpkgs.nixlore.dev>
In-Reply-To: <64543@nixpkgs.nixlore.dev>
References: <64543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64543#issuecomment-548904095
X-GitHub-Login: commando-crypto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue currently on current master (20 minutes ago)

![2019-11-01-182152_1052x686_scrot](https://user-images.githubusercontent.com/39086617/68047624-bf0cd180-fcd6-11e9-8183-089df62a33a8.png)
```

[nix-shell:~/repos/nixpkgs]$ git log | head
commit 895874d2145862249df3f78335f4dcf62ef01626
Author: Gabriel Ebner <gebner@gebner.org>
Date:   Fri Nov 1 17:59:14 2019 +0100

```
Steps to reproduce:
```
[cc@lappy386:~/repos/nixpkgs]$ nix-build -I ./ -A riot-web                                    these paths will be fetched (9.77 MiB download, 38.41 MiB unpacked):                                
  /nix/store/lk1j6w23p121r8nnr1clizmkp3vv513z-riot-web-1.5.0                                        copying path '/nix/store/lk1j6w23p121r8nnr1clizmkp3vv513z-riot-web-1.5.0' from 'https://cache.nixos.
org'...                                                                                             /nix/store/lk1j6w23p121r8nnr1clizmkp3vv513z-riot-web-1.5.0                                                                                                    
 [cc@lappy386:~/repos/nixpkgs]$ ls -la /nix/store/lk1j6w23p121r8nnr1clizmkp3vv513z-riot-web-1.5
.0/                                                                                                 bundles/            fonts/              index.html          mobile_guide/       themes/
welcome/                                                                                            config.json         i18n/               manifest.json       olm.35f4ef0.wasm    vector-icons/
welcome.html                                                                                        
config.sample.json  img/                media/              olm_legacy.js       version             

[cc@lappy386:~/repos/nixpkgs]$ ls -la /nix/store/lk1j6w23p121r8nnr1clizmkp3vv513z-riot-web-1.5
.0/index.html
-r--r--r-- 1 root root 4074 Jan  1  1970 /nix/store/lk1j6w23p121r8nnr1clizmkp3vv513z-riot-web-1.5.0/
index.html

```
![2019-11-01-182152_1052x686_scrot](https://user-images.githubusercontent.com/39086617/68047640-c9c76680-fcd6-11e9-9cef-7f85b2d09dcf.png)

EDIT mentions @pacien @worldofpeace
