From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 11:49:45 +0000
Message-ID: <36903.c372638932@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372638932
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure but I think you would need to rebuild the system with `nix.useSandbox = false;` to disable sandboxing on NixOS. And `nixStable2` uses a custom build of `busybox` for the sandbox `/bin/sh`, on 17.09 that's specified in https://github.com/NixOS/nixpkgs/blob/b47b4f3dd3c90dd158f2861e194be28d2600dfe2/pkgs/tools/package-management/nix/default.nix#L26 and https://github.com/NixOS/nixpkgs/blob/b47b4f3dd3c90dd158f2861e194be28d2600dfe2/pkgs/tools/package-management/nix/default.nix#L86 and it does indeed lack `command` builtin.
