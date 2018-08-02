From: "galaxite" <galaxite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 17:39:34 +0000
Message-ID: <44284.c410009116@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-410009116
X-GitHub-Login: galaxite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu I modified the commands you used a bit (because using them didn't work for me and also because the nixos github pages recommend something else), and it did not work. I'm not very experienced with the git workflow, so I'm just going to list out the commands I used:
```
git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
git remote add channels git://github.com/NixOS/nixpkgs-channels.git
git remote update channels
git checkout channels/nixos-unstable
git remote add upstream https://github.com/NixOS/nixpkgs.git
git fetch upstream pull/42846/head
git cherry-pick f26153754a1b6ac0d72adde9c75e1473463b4dbb
cd
sudo nixos-rebuild -I /home/[my name]/nixpkgs switch
```
Attempting to edit my `configuration.nix` file to use ambrop's solution after that and rebuilding in the same way as above still doesn't work and returns the `hardware.nvidia defined in /etc/nixos/configuration.nix does not exist` error.
