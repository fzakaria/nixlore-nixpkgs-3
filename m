From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox fails on Unstable to build
Date: Sun, 01 Oct 2017 12:15:09 +0000
Message-ID: <29982.c333372631@nixpkgs.nixlore.dev>
In-Reply-To: <29982@nixpkgs.nixlore.dev>
References: <29982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29982#issuecomment-333372631
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove this file and build again:
```
sudo nix-store --delete --ignore-liveness /nix/store/r9pdz70s6rjn1w8zm6sncgg2l6mwys6p-VirtualBox-5.1.26.tar.bz2
```

VirtualBox sources have not been updated since July. The size of your file is correct, but the hash sum is wrong. My guess is that you had that file cached for a while and then it got corrupted without any action from nix tools. You may also want to check health status of your disk and integrity of the file systems.
