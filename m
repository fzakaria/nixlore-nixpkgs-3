From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Fri, 04 Jan 2019 15:36:27 +0000
Message-ID: <9735.c451477980@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-451477980
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb: Thanks a lot, it worked. I had a typo. I am able to generate the image and run it with updated default-nix config.  However, there are still a few minor things to be done to get the system into a working state.

- Source the system profile
```
source /nix/var/nix/profiles/system/etc/profile
```
- Create proc dir (had few issues related to the proc not able to mount).
```
mkdir /mnt/proc
mount -t proc proc /mnt/proc
```
- Download the nixpkgs. As it cannot find the nixpkgs channel
```
# on host
wget https://github.com/NixOS/nixpkgs/archive/18.09.tar.gz
lxc file push nixpkgs18.09.tar.gz $CONTAINER/root/18.09.tar.gz

# inside lxc container
tar xzfv  nixpkgs18.09.tar.gz
export NIX_PATH="nixpkgs=/root/nixpkgs-18.09:$NIX_PATH"
nix-channel --update
```
