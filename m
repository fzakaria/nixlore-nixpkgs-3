From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: Make sure interfaces are renamed in stage-1
Date: Tue, 17 Sep 2019 09:46:57 +0000
Message-ID: <68953.rc325076854@nixpkgs.nixlore.dev>
In-Reply-To: <68953.patch.2368792f21b2@nixpkgs.nixlore.dev>
References: <68953@nixpkgs.nixlore.dev> <68953.patch.2368792f21b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68953#discussion_r325076854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -209,6 +216,8 @@ let
>        cp -v ${udev}/lib/udev/rules.d/60-cdrom_id.rules $out/
>        cp -v ${udev}/lib/udev/rules.d/60-persistent-storage.rules $out/
>        cp -v ${udev}/lib/udev/rules.d/80-drivers.rules $out/
> +      # Make sure interface is renamed in stage-1
> +      cp -v ${udev}/lib/udev/rules.d/80-net-link-setup-link.rules $out/

should be `80-net-setup-link.rules`
