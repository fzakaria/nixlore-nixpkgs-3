From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreswan: 3.18 -> 3.29, addressing CVE-2019-12312 & CVE-2019-10155
Date: Sun, 08 Dec 2019 03:23:06 +0000
Message-ID: <75186.rc355157159@nixpkgs.nixlore.dev>
In-Reply-To: <75186.patch.98096c036e4c@nixpkgs.nixlore.dev>
References: <75186@nixpkgs.nixlore.dev> <75186.patch.98096c036e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75186#discussion_r355157159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
> @@ -51,8 +58,6 @@ stdenv.mkDerivation {
>      sed -i -e 's|#!/usr/bin/python|#!/usr/bin/env python|' -e 's/^\(\W*\)installstartcheck()/\1sscmd = "ss"\n\0/' programs/verify/verify.in
>    '';
>  
> -  patches = [ ./libreswan-3.18-glibc-2.26.patch ];

Should this patch file be removed from the tree?
