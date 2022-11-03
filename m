From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The result of (nixos-install && nixos-enter) lacks the /tmp directory
Date: Thu, 03 Nov 2022 04:50:48 +0000
Message-ID: <39140.c1301636903@nixpkgs.nixlore.dev>
In-Reply-To: <39140@nixpkgs.nixlore.dev>
References: <39140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39140#issuecomment-1301636903
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should be reopened as it is the root cause of other problems like #73404. The line added with the fix (#80769) of this issue seems to fail on many uses of [`nixos-install.sh`](https://github.com/NixOS/nixpkgs/blob/46ec9351bbda7758d7c75392a5c7cdf812ebd3a7/nixos/modules/installer/tools/nixos-install.sh#L198) which calls `nixos-enter.sh` when attempting to install the bootloader. The error given is not being able to find the command `systemd-tmpfiles` when using chroot at this stage. Does anyone know why `systemd-tmpfiles` was supposed to be in PATH here in the first place? I can not understand how this fix used to work before.
