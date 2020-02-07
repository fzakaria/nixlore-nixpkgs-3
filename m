From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Feb 2020 19:41:48 +0000
Message-ID: <79370.rc376572520@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r376572520
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -16,25 +110,40 @@ in {
>            '';
>          };
>  
> -        base = mkOption {

Oops, this went past me, since this is a removed option, well, one could argue renamed, we want to `mkRemovedOptionModule` with a really quick text pointing towards `hardware.deviceTree.kernelPackage` and to look at the 20.03 release notes.

The end-users would otherwise just see that the option doesn't exist, now they would see an explanation as to why and be orientated about what to do.
