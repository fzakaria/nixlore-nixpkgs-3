From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 16:56:22 +0000
Message-ID: <61312.rc292560489@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291497387@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291497387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292560489
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,125 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, gnutar
> +, jdk  # optional (needed for `dsmj` GUI application)

Good point! The documentation https://www-01.ibm.com/support/docview.wss?uid=swg21052223#Version%208.1 asks for "JRE 7 or JRE 8", so I'm now using "jdk8".

For certain functionality, it also recommends "the acl package" and "libdevmapper.so v1.01 or higher".

* Grepping through the result of the build process and using the `strings` utility shows that there are indeed some `setfacl` and `getfacl` command lines in binary files. While I never tested/used any acl functionality of TSM, I guess it's wiser to put `{s,g}etfacl` in the `PATH`. The increase in closure size should be minimal and it might help other users.
* The only file referencing `libdevmapper.so` seems to be `opt/tivoli/tsm/client/ba/bin/plugins/libPiIMG.so` (apart from many language-specific help files). However, autopatchelf doesn't complain about a missing library. Adding `lvm2` to `builtInputs` also does not generate a dependency on `lvm2`. So I'm ignoring this (optional) dependency for now.
