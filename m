From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use rump kernel fs-utils to build disk images instead of a VM
Date: Tue, 06 Oct 2015 15:56:18 +0000
Message-ID: <10257.c145908719@nixpkgs.nixlore.dev>
In-Reply-To: <10257@nixpkgs.nixlore.dev>
References: <10257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10257#issuecomment-145908719
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't see how it's cleaner - it sounds more complicated. For instance, currently we can just run `switch-to-configuration boot` in the VM to install Grub, which presumably wouldn't work if you don't have a block device to write to.

Once upon a time we used User-Mode Linux for this sort of thing, but I don't know if that's still viable (I have the impression it's kind of dead).
