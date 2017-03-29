From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Initrd-SSH and Host Key generation
Date: Wed, 29 Mar 2017 00:01:03 +0000
Message-ID: <24399.c289941302@nixpkgs.nixlore.dev>
In-Reply-To: <24399@nixpkgs.nixlore.dev>
References: <24399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24399#issuecomment-289941302
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use this: `  boot.initrd.prepend = ["${/initrdsshkey.cpio.gz}"];`? Would that allow us to store something into the initrd without exposing it to the global nix store? If this is possible, it could be done via a systemd one shot service similar to how sshd autogenerates the host key.
