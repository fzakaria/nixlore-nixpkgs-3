From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Wed, 16 Sep 2015 23:01:32 +0000
Message-ID: <9893.c140919999@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140919999
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, he says it got stuck booting the system but doesn't say where. My
guess is that it is the same issue with the kernel driver putting nouveau
in an unusable state for the iso when used with new cards. The reason
everything is fine when you enable the proprietary driver is because it
blacklists the kernel modules which cause it to normally fail. It may not
actually be an issue of xorg, but a side effect of enabling the proprietary
driver there.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix

On Wed, Sep 16, 2015, 15:52 Vladimír Čunát notifications@github.com wrote:

> No, but I don't see how else would X find the nouveau module; perhaps we
> should provide it to better handle X on nvidia without specifying
> videoDrivers.
> 
> This is likely completely separate thing from console breaking due to KMS
> (which is what the report looks like).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140918688.
