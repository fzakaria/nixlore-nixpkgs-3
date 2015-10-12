From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Mon, 12 Oct 2015 00:51:47 +0000
Message-ID: <10261.c147267545@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-147267545
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After asking around in the IRC about the issue a solution has been found. It fortunately had nothing to do with BTRFS. If nix.readOnlyStore is enabled, which it is by default, and the Nix store is mounted in your file system as being writable then Nix will [remount it as a read-only filesystem](https://github.com/NixOS/nixpkgs/blob/0761f81da71fc6a940c7f51129b6c7717db78e87/nixos/modules/system/boot/stage-2-init.sh#L60) causing the problem. If Nix store is mounted as read-only this code will not be executed and the problem is resolved.

The problem only seems to occur when nix.useChroot is enabled, although initially I had chroot enabled and the problem did not occur, so I am not completely sure about this, maybe it only seemed to work, because when you enable chroot, that build will be done with the old setting. However in my current configuration, I consistently get that if nix.readOnlyStore is enabled, my mount is writable, and useChroot is disabled, it works without any problems, and after enabling useChroot again, the problem will return.

I will not yet close the issue, because someone on the IRC with the same problem, which I assume is the same person as the submitter of issue 611, will be reporting whether it also solved that issue.
