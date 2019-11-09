From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] More flexible systemd expression for minimal builds
Date: Sat, 09 Nov 2019 10:34:46 +0000
Message-ID: <72802.rc344438511@nixpkgs.nixlore.dev>
In-Reply-To: <72802.patch.a80a7197a5c2@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev> <72802.patch.a80a7197a5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802#discussion_r344438511
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -137,6 +197,7 @@ in stdenv.mkDerivation {
>  
>    preConfigure = ''
>      mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
> +    export AR="gcc-ar"  # For LTO

This might need a prefix for cross compiling:

```
export AR="${stdenv.cc.targetPrefix}gcc-ar"
```
