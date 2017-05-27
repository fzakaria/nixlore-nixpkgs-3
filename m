From: "jamesbroadhead" <jamesbroadhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild does not cache the expressions tarball, making nixos hard to use on without internet or on slow/intermittent connections
Date: Sat, 27 May 2017 11:03:47 +0000
Message-ID: <26149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26149
X-GitHub-Login: jamesbroadhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nixos-rebuild downloads the expressions tarball on every call. This could be cached with a timestamp, then queried with HEAD & comparing the last-modified timestamp. 

```
$ nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre107928.65477dcd34/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre107928.65477dcd34/nixexprs.tar.xz’... 
[3623/9513 KiB, 18.2 KiB/s]
```
This is particularly frustrating with repeated invocations. 


### Steps to reproduce
Repeatedly call `nixos-rebuild switch` with network conditioning which the your connection or introduces packet dropping



## Technical details

* System: 17.09pre105622.f0fac3b578 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre107928.65477dcd34"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26149
