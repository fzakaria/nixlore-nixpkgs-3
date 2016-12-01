From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 01:39:10 +0000
Message-ID: <19529.rc90368258@nixpkgs.nixlore.dev>
In-Reply-To: <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90368258
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -42,6 +42,8 @@ pkgs.vmTools.runInLinuxVM (
>            mv closure xchg/
>          '';
>        buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
> +      allowSubstitutes = false;

Are you sure you want to change system level parameters in package pull request?
If you need those in package tests maybe worth to override those variables in package specific tests rather than globally?
