From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Wed, 14 Nov 2018 02:16:30 +0000
Message-ID: <31889.c438512528@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-438512528
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rebuild above is missing the `switch` command.  More verbosely, if you already have nixpkgs checked out in $HOME/nixpkgs:
```
cd nixpkgs/
git remote add vcunat https://github.com/vcunat/nixpkgs.git
git fetch vcunat
git checkout -b vboxvideo vcunat/p/vboxvideo
cd
sudo nixos-rebuild -I nixpkgs=$HOME/nixpkgs/
```

I'm building it now...
