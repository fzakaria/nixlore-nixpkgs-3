From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Mon, 05 Nov 2018 23:52:12 +0000
Message-ID: <49671.c436079858@nixpkgs.nixlore.dev>
In-Reply-To: <49671@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#issuecomment-436079858
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further investigation, it turns out mounting devices whose paths contain colons was always broken in bcachefs due to the multidev syntax using that character as a separator. This is masked in userspace by realpath (or something akin), which means for single devices a path like /dev/sdxy is passed to mount instead of one with colons. Multidev mounts with colons in the paths, however, do not work.
In stage 1, this replacement does not happen, which means filesystems that are required for booting can not have a colon in their mount path.
We will have to wait for the planned fix from upstream to fix that, which will change multidev mounting to use the filesystem UUID instead of colon syntax. For now we simply accept this as a fact of life and handle unlocking accordingly. This also means that you will have to wait for multidevs to timeout before they are mounted until then, because I don't want to potentially break other stuff just to work around a broken (and hopefully soon removed) design.
Thanks to @RX14 for helping confirm the issue.
