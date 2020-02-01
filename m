From: "gcoakes" <gcoakes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Sat, 01 Feb 2020 20:18:15 +0000
Message-ID: <66406.c581065573@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-581065573
X-GitHub-Login: gcoakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luis-Hebendanz, I'm fairly certain you have blkDevice and device reversed. If I'm understanding the documentation correctly (and that's how I have mine setup), then device is supposed to be the unencrypted block device (e.g. `/dev/mapper/cryptswap`) and the blkDevice is supposed to be the luks encrypted device. I'm having some issues with `swapDevices.*.encrypted` myself but my system is at least properly swapping on the proper device.
