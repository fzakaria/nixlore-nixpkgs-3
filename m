From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:28:05 +0000
Message-ID: <21268.rc96099851@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.08a185540e28@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.08a185540e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96099851
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -279,11 +279,11 @@ stdenv.mkDerivation {
> [...]
> -    coreutils = coreutils.crossDrv;
> -    binutils = binutils.crossDrv;
> -    cc = cc.crossDrv;
> +    #shell = shell.crossDrv + shell.crossDrv.shellPath;
> +    #libc = stdenv.ccCross.libc;
> +    #coreutils = coreutils.crossDrv;
> +    #binutils = binutils.crossDrv;
> +    #cc = cc.crossDrv;

Why not just remove these lines?
