From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf breaks boot
Date: Sat, 04 May 2019 19:08:58 +0000
Message-ID: <58127.c489356336@nixpkgs.nixlore.dev>
In-Reply-To: <58127@nixpkgs.nixlore.dev>
References: <58127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58127#issuecomment-489356336
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent quite some time investigating these errors while packaging VirtualBox 6, and finally figured it out and that it's not specific to VirtualBox 6. The precise problem seems to be that `vboxguest` module from the kernel (which apparently has priority over the `vboxguest` modules from additions) does not provide the symbols needed by the `vboxsf` module from the additions (the kernel has no `vboxsf` yet). I don't see any way to fix it other than disable the mainline modules (also `vboxvideo`) - until the kernel also has `vboxsf` and we no longer need modules from additions. Note that blacklisting `vboxguest` would not solve the problem.
