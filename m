From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 01:10:28 +0000
Message-ID: <44284.c409773019@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409773019
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ambrop72's solution hasn't been merged into nixpkgs yet (https://github.com/NixOS/nixpkgs/pull/42846), you need a local nixpkgs to use that. You then reference it through `nixos-rebuild -I nixpkgs=PATH_TO_NIXPKGS`. Since I normally don't use the channels anymore I made an alias for it, `nixos-rebuild-local`:
```
which nixos-rebuild-local
nixos-rebuild-local: aliased to nixos-rebuild -I nixpkgs=/home/xxxx/Downloads/nixpkgs
```
Clone repo (EDIT: easier instructions?)
```shell
git clone https://github.com/NixOS/nixpkgs-channels.git
cd nixpkgs-channels
git checkout CHANNEL
git remote add upstream https://github.com/NixOS/nixpkgs.git
git remote -v
git fetch upstream pull/42846/head
git cherry-pick f26153754a1b6ac0d72adde9c75e1473463b4dbb
```
