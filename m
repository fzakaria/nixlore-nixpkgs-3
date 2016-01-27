From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Wed, 27 Jan 2016 16:27:53 +0000
Message-ID: <12613.c175725707@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-175725707
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are missing that the default NixOS behavior for an Amazon image could be putting /nix and /tmp on /disk0, just because it exists and is assumed to be larger than the root volume.
On a fresh instance:
[root@ip-10-32-25-60:/disk0/root/nix/store]# df -h .
Filesystem      Size  Used Avail Use% Mounted on
/dev/xvdb       3.9G  994M  2.7G  27% /disk0
[root@ip-10-32-25-60:/disk0/root/nix/store]# df -h /
Filesystem                Size  Used Avail Use% Mounted on
/dev/disk/by-label/nixos   20G  955M   18G   6% /

I can submit the change I'm thinking of that would check the block device size for the root and subsequent disks and if the root is larger than the the other discovered attached disks, don't use the unionfs. Would that help illustrate the point?
