From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building ISO takes excessive amounts of time+memory
Date: Tue, 26 Mar 2019 23:11:16 +0000
Message-ID: <57984.c476889395@nixpkgs.nixlore.dev>
In-Reply-To: <57984@nixpkgs.nixlore.dev>
References: <57984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57984#issuecomment-476889395
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Slabity! The issue is fixed in nixpkgs master and 19.03, but if you need it on 18.09, there is workaround:
```
  nixpkgs.overlays = [
    (self: super: super.lib.optionalAttrs (super.system != "i686-linux")  
       { inherit (super.pkgsi686Linux) grub2_efi; })
  ];
```
