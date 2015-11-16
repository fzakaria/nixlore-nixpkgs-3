From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make iso network bootable
Date: Mon, 16 Nov 2015 16:57:22 +0000
Message-ID: <2100.c157096584@nixpkgs.nixlore.dev>
In-Reply-To: <2100@nixpkgs.nixlore.dev>
References: <2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-157096584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a module to do a little of the PXE hosting configuration. I tried to get generate a squashfs and then insert that into the initrd, but generating the store closure before the initrd causes an infinite recursion. I'm not making a PR for the PXE stuff but its here if someone wants to pick it up.

https://github.com/ehmry/nixpkgs/commit/571f5ec4b12b6bec5704002f895628dec0d95412
