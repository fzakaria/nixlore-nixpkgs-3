From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Wed, 22 May 2019 13:26:46 +0000
Message-ID: <61883.rc286488502@nixpkgs.nixlore.dev>
In-Reply-To: <61883.patch.cb7f641b21b7@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev> <61883.patch.cb7f641b21b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#discussion_r286488502
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
> @@ -11,6 +11,15 @@ buildPythonPackage rec {
>    pname = "bepasty";
>    version = "0.5.0";
>  
> +  patches = [
> +    # Fix for bytes under Python 3
> +    # See https://github.com/bepasty/bepasty-server/issues/200
> +    (fetchpatch {

fetchpatch is missing
