From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Feb 2020 20:18:34 +0000
Message-ID: <79370.rc376588092@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc376572520@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc376572520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r376588092
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -16,25 +110,40 @@ in {
>            '';
>          };
>  
> -        base = mkOption {

I have used files from `raspberrypifw` in the past, though that caused a few issues with a mismatched kernel so I wouldn't necessarily recommend it. I think it's good to have this option just in case somebody has hardware the kernel doesn't include a device-tree for.
