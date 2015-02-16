From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update QEMU Nixos Virtual Machine
Date: Mon, 16 Feb 2015 19:04:22 +0000
Message-ID: <5995.c74557059@nixpkgs.nixlore.dev>
In-Reply-To: <5995@nixpkgs.nixlore.dev>
References: <5995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5995#issuecomment-74557059
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian, thanks for going through that PR.

About the read/writable disk image for the root filesystem. When building the VM with a bootloader, then an additional disk image is created which is read-only---I didn't touch that part. But as it seems that QEMU can't use a readonly disk image in combination with a pre-defined boot order, I'm creating a temporary overlay that is writable. Does that make sense?
