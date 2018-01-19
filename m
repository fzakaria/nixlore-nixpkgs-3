From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Fri, 19 Jan 2018 09:07:59 +0000
Message-ID: <33990.c358907231@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-358907231
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. You could try checking out the git repo and reverting that commit and installing from there?

```
# apt install -y git
# git clone https://github.com/nixos/nixpkgs-channels nixpkgs -b nixos-17.09
# cd nixpkgs
# git revert 77ce02201e1bc7facabb774d7e9996ab803145d2 --no-edit
# export NIX_PATH=nixpkgs=$PWD:nixos=$PWD/nixos
```
Then proceed with the instructions, bar any setting of NIX_PATH.

I'll also see if I can reproduce this on another cloud host.
