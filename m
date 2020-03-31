From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: init at 1.17.1
Date: Tue, 31 Mar 2020 15:08:02 +0000
Message-ID: <80610.rc400990068@nixpkgs.nixlore.dev>
In-Reply-To: <80610.patch.6cf4bed3f054@nixpkgs.nixlore.dev>
References: <80610@nixpkgs.nixlore.dev> <80610.patch.6cf4bed3f054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80610#discussion_r400990068
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +, kerberos
> +}:
> +
> +# from justinwoo/azuredatastudio-nix 
> +# https://github.com/justinwoo/azuredatastudio-nix/blob/537c48aa3981cd1a82d5d6e508ab7e7393b3d7c8/default.nix
> +
> +let
> +  dynamic-linker = stdenv.cc.bintools.dynamicLinker;

This is only used one out of two times. It should either be consistently used or remove, I think removing it would be better.
