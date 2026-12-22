From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 20:05:58 +0000
Message-ID: <603760.rc5023213179@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5023213179
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -98,8 +99,79 @@ let
>          ${compressorExe} ${lib.escapeShellArgs config.system.build.initialRamdisk.compressorArgs} >> "$1"
>      '';
>  
> -in
> +  initialRamdiskSecretAppenderCreds =

This is quite an unfortunate design still. However, it doesn't need to be fixed in this PR. I think getting systemd-creds support in even while keeping the appender API is still valuable.

However, ideally, this should not be some random script that is executed by the bootloader installer script but instead directly added to the initrd or added to the ESP in some other way.
