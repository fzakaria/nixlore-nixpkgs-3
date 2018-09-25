From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 04:32:39 +0000
Message-ID: <34409.rc220055933@nixpkgs.nixlore.dev>
In-Reply-To: <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r220055933
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -298,12 +307,13 @@ rec {
> [...]
> -  runInLinuxVM = drv: lib.overrideDerivation drv ({ memSize ? 512, QEMU_OPTS ? "", args, builder, ... }: {
> +  runInLinuxVM = drv: lib.overrideDerivation drv ({ memSize ? 512, QEMU_OPTS ? "", args, builder, ...  } @ moreArgs : {
>      requiredSystemFeatures = [ "kvm" ];
>      builder = "${bash}/bin/sh";
>      args = ["-e" (vmRunCommand qemuCommandLinux)];
>      origArgs = args;
>      origBuilder = builder;
> +    diskInterface = "${moreArgs.diskInterface}";

Note that this is *not* only called by just the `qemu-vm` module, so you really need to take care of falling back to a default value.
