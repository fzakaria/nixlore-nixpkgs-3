From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Mon, 06 Aug 2018 14:00:57 +0000
Message-ID: <29441.rc207901373@nixpkgs.nixlore.dev>
In-Reply-To: <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev> <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#discussion_r207901373
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -414,12 +509,6 @@ in
>                      description = "The filesystem of the unencrypted device.";
>                    };
>  
> -                  mountPoint = mkOption {

Please add a release-note about the removal of `boot.initrd.luks.devices.<name?>.yubikey.storage.mountPoint`, and the expected upgrade path for a user that previously used this option.
