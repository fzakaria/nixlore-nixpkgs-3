From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Mon, 18 Apr 2016 22:27:24 +0000
Message-ID: <2079.c211607463@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-211607463
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize gists didn't have issue tracking, so I've now promoted the gist to a project:
https://github.com/elitak/nixos-infect
Please file issues there so we keep comments here pertinent to nixos-assimilate.

@wmertens I only saw the "unshare" problem on Gentoo ARM hosts when I was performing the installation manually. The issue usually preventing bind/no-mount roots on cloud VPSes is the bash permission error one:
https://github.com/NixOS/nixpkgs/issues/10230

The installation needs to perform at least 2 copies anyway: one from the running system to the newroot, and one rsync back. The only cost incurred by that bug is that you need to zero out about 2GB for a loopback image. It's possible to do everything at once inside nixos-install, but that's out of the scope of my script. If I need dozens of NixOS VPSes, I will clone the first to the subsequent ones using either snapshots/imaging provided by the vendor or rsync -a --delete /tmp/rootbindmount/ secondhost:/tmp/rootbindmount/ (then reboot -f secondhost). I don't want to be putting that much load on the NixOS binary cache servers anyway; cloud-local rsync/snapshotting is the way to go.

@0xABAB, I know it's fragile; it's up to the user to know for himself if he needs something better. I'm just recommending the simplest, most optimistic way to do it. That optimism is a theme throughout the script. I want to keep it as simple as possible so that fixes can be easily made by users. The script is not idempotent, so the only thing screen really adds is avoidance of termination-by-disconnect.

nixos-assimilate, whenever it drops, will make the effort to handle every case. I will contribute to that endeavor as soon as I'm allowed to, starting with Digital Ocean support.
