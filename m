From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: check machine personalities for all non-x86 architectures
Date: Wed, 22 Aug 2018 18:52:06 +0000
Message-ID: <45472.rc212068320@nixpkgs.nixlore.dev>
In-Reply-To: <45472.patch.ee152d568724@nixpkgs.nixlore.dev>
References: <45472@nixpkgs.nixlore.dev> <45472.patch.ee152d568724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45472#discussion_r212068320
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = stdenv.lib.optional libunwind.supportsHost libunwind; # support -k
>  
> -  configureFlags = stdenv.lib.optional (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV) "--enable-mpers=check";
> +  configureFlags = stdenv.lib.optional (!stdenv.hostPlatform.isx86_64 && !stdenv.hostPlatform.isi686) "--enable-mpers=check";

Looks good!. But you can actually do ```stdenv.hostPlatform.isx86``` I believe (which covers both of these.)
