From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iscsiadm can't load modules, so let's update open-iscsi and patch it.
Date: Sat, 30 Apr 2016 17:45:07 +0000
Message-ID: <15060.c215983242@nixpkgs.nixlore.dev>
In-Reply-To: <15060@nixpkgs.nixlore.dev>
References: <15060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15060#issuecomment-215983242
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like a headache to fix. I am happy to see this rolled back.

I spotted copies of librt.so/libc.so/libkmod.so in my initrd in /nix/store/extra-utils.../lib. There seems to be support in nixos/modules/system/boot/stage-1.nix to put dynamic binaries into your initrd. config.boot.initrd.extraUtilsCommands provides a hook into this build process. If you are adventurous, could you try setting this to something like "copy_bin_and_libs ${pkgs.openiscsi}/bin/iscsistart"?
