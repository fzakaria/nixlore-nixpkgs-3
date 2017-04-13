From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 23:40:15 +0000
Message-ID: <24871.rc111508117@nixpkgs.nixlore.dev>
In-Reply-To: <24871.rc111489927@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev> <24871.rc111489927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#discussion_r111508117
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>        ++ optional aclSupport acl.crossDrv
>        ++ optional attrSupport attr.crossDrv
>        ++ optionals selinuxSupport [ libselinux.crossDrv libsepol.crossDrv ]
> -      ++ optional (stdenv.ccCross.libc ? libiconv)
> +      ++ optional (stdenv.ccCross or {} ? libc.libiconv)

I think the Nix `or` operator doesn't help you when an attribute is set to null, unlike the "or" operations in a lot of other languages.  The `or` is just used to specify a backup value in case the attribute path you specified to the left cannot be evaluated because one of the attributes is missing.  Anyway, I'm sure you are able to play around with it and find a simple expression that works.
