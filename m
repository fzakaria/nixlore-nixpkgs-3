From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS VMs: `boot.tmpOnTmpfs` tmpfs masks 9P mount-points
Date: Fri, 03 Feb 2017 12:03:28 +0000
Message-ID: <21490.c277231710@nixpkgs.nixlore.dev>
In-Reply-To: <21490@nixpkgs.nixlore.dev>
References: <21490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21490#issuecomment-277231710
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed this; because of `mkVMOverride` you need `/tmp` mount to be defined inside `qemu-vm.nix` module, or it won't work.
