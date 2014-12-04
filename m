From: "wcbeard" <wcbeard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.8.3 fails to build on OSX Yosemite
Date: Thu, 04 Dec 2014 02:39:11 +0000
Message-ID: <5122.c65529252@nixpkgs.nixlore.dev>
In-Reply-To: <5122@nixpkgs.nixlore.dev>
References: <5122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5122#issuecomment-65529252
X-GitHub-Login: wcbeard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @vcunat, I got it to compile with the fork. For those as unfamiliar with nix as I am, I did the following

```
git clone git@github.com:copumpkin/nixpkgs.git nixpkgs-darwin
cd nixpkgs-darwin
git checkout pure-darwin
export NIXDARWIN=~/nixpkgs-darwin
nix-env -i ghc -f $NIXDARWIN
```
