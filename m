From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix xorg glx missing lib regression
Date: Tue, 24 Feb 2015 11:43:54 +0000
Message-ID: <6546.c75742299@nixpkgs.nixlore.dev>
In-Reply-To: <6546@nixpkgs.nixlore.dev>
References: <6546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6546#issuecomment-75742299
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
Whoops, I misinterpreted what the issue was. It's not that it deletes files, but rather when it creates symlinks. [libglx.so doesn't get linked to libglx.so.346.35](https://github.com/NixOS/nixpkgs/blob/77986803a63a95505658e942d5e59d78279f1818/pkgs/os-specific/linux/nvidia-x11/builder.sh#L39). It definitely made xorg not find libglx. This is what I get for trying to fix bugs when tired. :/

Edit: $out/lib/xorg/modules/extensions/libglx.so that is
