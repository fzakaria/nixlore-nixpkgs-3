From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:32:42 +0000
Message-ID: <19529.rc90541973@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90368258@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90368258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90541973
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -42,6 +42,8 @@ pkgs.vmTools.runInLinuxVM (
>            mv closure xchg/
>          '';
>        buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
> +      allowSubstitutes = false;

I don't know why this was set... so I remove it and tests are still ok.
