From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal: init at 2.0.5
Date: Thu, 05 Apr 2018 21:12:35 +0000
Message-ID: <38443.rc179602488@nixpkgs.nixlore.dev>
In-Reply-To: <38443.rc179557030@nixpkgs.nixlore.dev>
References: <38443@nixpkgs.nixlore.dev> <38443.rc179557030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38443#discussion_r179602488
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pywal/default.nix b/pkgs/misc/pywal/default.nix
> @@ -0,0 +1,24 @@
> +{ imagemagick, feh, python36Packages, fetchFromGitHub, makeWrapper, stdenv }:
> +python36Packages.buildPythonApplication rec {
> +  pname = "pywal";
> +  version = "2.0.5";
> +  meta = {
> +    description = "Generate and change colorschemes on the fly. A 'wal' rewrite in Python 3.";
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.unix;

Don't forget to add `inherit (src.meta) homepage;`.
