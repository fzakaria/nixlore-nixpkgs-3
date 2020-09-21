From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [unstable channel] Compilation error "error: unknown type name 'time_t'" in `exfat` package
Date: Mon, 21 Sep 2020 12:48:20 +0000
Message-ID: <86004.c696091527@nixpkgs.nixlore.dev>
In-Reply-To: <86004@nixpkgs.nixlore.dev>
References: <86004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86004#issuecomment-696091527
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the same issue while trying to switch from the current stable to the latest kernel. I also had [similar errors in other packages](https://gist.github.com/kolaente/47afe8491dcb8b16f58aec06af632d10) like virtualbox with the unstable kernel, when using the kernel from 20.03 it seems to work.

I have `boot.extraModulePackages = [ config.boot.kernelPackages.exfat-nofuse ];` in my `configuration.nix`. When I remove that rebuilding the system works. I'd still like to be able to mount fat devices though, any hints on how to achieve that?
