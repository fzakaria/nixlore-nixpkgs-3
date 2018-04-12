From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 12 Apr 2018 15:50:35 +0000
Message-ID: <38822.rc181131809@nixpkgs.nixlore.dev>
In-Reply-To: <38822.rc181109301@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev> <38822.rc181109301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#discussion_r181131809
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -44,6 +44,15 @@ in rec {
>    eject = singleBinary "eject" {
>      linux = pkgs.utillinux;
>    };
> +  getconf = singleBinary "getconf" {
> +    linux = if (hostPlatform.libc == "glibc") then pkgs.glibc.bin
> +                                              else pkgs.netbsd.getconf;

It looks like the busybox version is just a patched version of glibc’s.
