From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 20:29:29 +0000
Message-ID: <44284.c410057994@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-410057994
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `sudo nixos-rebuild -I nixpkgs=/home/[my name]/nixpkgs switch`. You don't need to add upstream through that method since the remote origin should point to the same url. So something like this

```sh
git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
git remote add channels git://github.com/NixOS/nixpkgs-channels.git
git remote update channels
git checkout channels/nixos-unstable
git fetch origin pull/42846/head
git cherry-pick f26153754a1b6ac0d72adde9c75e1473463b4dbb
cd
sudo nixos-rebuild -I nixpkgs=/home/[my name]/nixpkgs switch
```

To then update your repository fetch then rebase if there's an update.

```sh
cd nixpkgs
git fetch channels nixos-unstable
git rebase channels/nixos-unstable
```

Using Nvidia Prime requires a reboot as well if I'm not mistaken.
