From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ChromiumOS kernels
Date: Sun, 17 Jan 2016 16:28:59 +0000
Message-ID: <12309.c172347131@nixpkgs.nixlore.dev>
In-Reply-To: <12309@nixpkgs.nixlore.dev>
References: <12309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12309#issuecomment-172347131
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens, I added a nix-expression for the latest Raphael's kernel (4.4) but haven't opened a pull request yet.

The problem is that I was unable to boot successfully: part of my system resides on external usb drive and initrd cannot access it. I suspect there are missing modules as the drive is recognized in the emergency terminal. The same story for 4.3 kernel which worked well when my system was completely on internal drive.

You can check my repository's branch (https://github.com/zohl/nixpkgs/tree/linux-samus) for the nix-expression and test it yourself. If it works well in your case, I'll open a PR and try to fix my initrd.
