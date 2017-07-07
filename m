From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Fri, 07 Jul 2017 08:44:39 +0000
Message-ID: <27199.c313624345@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-313624345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User is in wheel and libvirtd. I have found the same issue discussed on [arch][1], with some hack changing ownership of the device to group 'spice'. Also, from same thread, assigning the device manually before starting the VM should work(I havent tested this yet, ongoing)

[1]:https://bugs.archlinux.org/task/49179
