From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Tue, 13 Aug 2019 20:30:47 +0000
Message-ID: <66528.rc313598116@nixpkgs.nixlore.dev>
In-Reply-To: <66528.patch.53349b9c276e@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev> <66528.patch.53349b9c276e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#discussion_r313598116
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/x86_64.nix b/pkgs/stdenv/linux/bootstrap-files/x86_64.nix
> @@ -1,9 +1,12 @@
> [...]
> +  busybox = import <nix/fetchurl.nix> {
> +    url = https://lblasc-nix-dev.s3-eu-west-1.amazonaws.com/0zaxybl83qf0qc8bd3qb6z084jx94xv0-stdenv-bootstrap-tools/on-server/busybox;
> +    sha256 = "1jyhi0irfgd8c8hwck3ym2qn8v29s3jm6a3cfilvilxjcblhzngx";
> +    executable = true;
> +  };
> +
>    bootstrapTools = import <nix/fetchurl.nix> {
> -    url = http://tarballs.nixos.org/stdenv-linux/x86_64/4907fc9e8d0d82b28b3c56e3a478a2882f1d700f/bootstrap-tools.tar.xz;

Why do these need to be updated? While we have to do this regularly for darwin compatibility, there hasn't been a reason to update these for linux since early 2016.
