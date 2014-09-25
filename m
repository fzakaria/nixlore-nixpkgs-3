From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cryptodisk support for Grub
Date: Thu, 25 Sep 2014 18:15:28 +0000
Message-ID: <4193.c56860434@nixpkgs.nixlore.dev>
In-Reply-To: <4193@nixpkgs.nixlore.dev>
References: <4193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4193#issuecomment-56860434
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW: why using LVM when FS is BTRFS

I use LVM and some of my FSes (on multiple volumes) are BtrFS. I don't
consider BtrFS stable enough for /home/ (and I _have_ used it for /home/
in the past).

My reason is:
1. Unification between management of ext4 and btrfs partitions.
2. Damage control: I still manage to corrupt BtrFS from time to time and
I am not sure how this would work with subvolumes. It so happens that
the partition that gets most damage is /nix/ — I want to keep it this 
way (as for /home/, I just gave up on using BtrFS there for now).
