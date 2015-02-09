From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Mon, 09 Feb 2015 17:18:17 +0000
Message-ID: <6265.c73549053@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73549053
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a bug in new kernels regarding xhci bus initialization so the USB
device never comes up. As far as I can tell this only affects haswell on
3.18+ kernels.
On Feb 9, 2015 9:10 AM, "lethalman" notifications@github.com wrote:

> As I read the code of the stage-1:
> https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh
> 
> It seems like that file either doesn't exist under /mnt-root/iso or the
> wrong /dev/root gets mounted.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73547518.
