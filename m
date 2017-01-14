From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:16:28 +0000
Message-ID: <21268.rc96103078@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96099851@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96099851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103078
X-GitHub-Login: Ericson2314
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

Heh, this is me not finishing trying to figure whether they are needed. there's a lot of knots to untangle!
