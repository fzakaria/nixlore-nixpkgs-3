From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to use qboot
Date: Thu, 04 Jun 2020 12:19:45 +0000
Message-ID: <88574.rc435209306@nixpkgs.nixlore.dev>
In-Reply-To: <88574.patch.55912f353521@nixpkgs.nixlore.dev>
References: <88574@nixpkgs.nixlore.dev> <88574.patch.55912f353521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88574#discussion_r435209306
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qboot/default.nix b/pkgs/applications/virtualization/qboot/default.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation {
>  
>    hardeningDisable = [ "stackprotector" "pic" ];
>  
> +  passthru.tests = nixosTests.qboot;

This is usually an attrset
