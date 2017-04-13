From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 21:24:44 +0000
Message-ID: <24871.rc111490660@nixpkgs.nixlore.dev>
In-Reply-To: <24871.rc111489927@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev> <24871.rc111489927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#discussion_r111490660
X-GitHub-Login: Ericson2314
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

@DavidEGrayson's is nice too. I have no idea whether it works. These sort of "utility attrs" aren't very consistent in nixpkgs, sadly.
