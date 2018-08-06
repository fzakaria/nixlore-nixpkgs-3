From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Mon, 06 Aug 2018 14:33:24 +0000
Message-ID: <29441.rc207913118@nixpkgs.nixlore.dev>
In-Reply-To: <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev> <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#discussion_r207913118
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -414,12 +509,6 @@ in
> [...]
>  
> -                  mountPoint = mkOption {
> -                    default = "/crypt-storage";
> -                    type = types.str;
> -                    description = "Path where the unencrypted device will be mounted during early boot.";
> -                  };
> -
>                    path = mkOption {

Note: (*nothing to change here*)

The `path` is written as if an absolute path, bit this seems to be relative to the root *of the yubikey*. The semantics of the option *did not change with the updated code*. The only difference I can see is that the mount point is now hard-coded to `/crypt-storage` instead of being an option, but *the code will look at `/crypt-storage/crypt-storage/default` using the default options, both previously and now.

I'm leaving this note as I was about to ask for changes in the confusion this caused.
