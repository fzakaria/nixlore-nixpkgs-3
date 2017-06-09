From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add imagePreviewSupport option and make previews work out of the box
Date: Fri, 09 Jun 2017 14:48:17 +0000
Message-ID: <26453.rc121145146@nixpkgs.nixlore.dev>
In-Reply-To: <26453.patch.08ba40ae9cb2@nixpkgs.nixlore.dev>
References: <26453@nixpkgs.nixlore.dev> <26453.patch.08ba40ae9cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26453#discussion_r121145146
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -1,4 +1,7 @@
> -{ stdenv, fetchurl, pythonPackages, w3m, file, less }:
> +{ stdenv, fetchurl, pythonPackages, file, less
> +, imagePreviewSupport ? true, w3m ? null}:

I wonder what the purpose of defaulting w3m to `null` is? As far as I can tell, the expression fails to evaluate if `w3m = null` is in fact passed here (provided `imagePreviewSupport = true`). That'd require user intervention of course, but still seems odd to default to an invalid combination of parameter values.
