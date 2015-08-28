From: "fudanchii" <fudanchii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers = false; can lock you out of root
Date: Fri, 28 Aug 2015 02:16:47 +0000
Message-ID: <7308.c135608381@nixpkgs.nixlore.dev>
In-Reply-To: <7308@nixpkgs.nixlore.dev>
References: <7308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7308#issuecomment-135608381
X-GitHub-Login: fudanchii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got an issue with this, Totally not expecting adding `mutableUsers=false` will actually _mutate_ shadow file and lock all the user out. Can't even login to single user mode since nixOS doesn't have sulogin. This rather ironic.

Any workaround for this? I tried to mount the disk from installer cd and unlock the user from /etc/shadow but it keeps reverting the file. Can I do nixos-rebuild from the installer environment? any chroot?
