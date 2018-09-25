From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISO/OVA closure size reductions
Date: Tue, 25 Sep 2018 11:31:43 +0000
Message-ID: <47296.rc220154959@nixpkgs.nixlore.dev>
In-Reply-To: <47296.patch.1427c50cea86@nixpkgs.nixlore.dev>
References: <47296@nixpkgs.nixlore.dev> <47296.patch.1427c50cea86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296#discussion_r220154959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -83,6 +83,8 @@ in stdenv.mkDerivation rec {
>      "statdpath=$(TMPDIR)"
>    ];
>  
> +  stripDebugList = [ "lib" "libexec" "bin" "etc/systemd/system-generators" ];
> +

Compiled binaries in `etc/**` :scream:
