From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 21:37:17 +0000
Message-ID: <24871.rc111492917@nixpkgs.nixlore.dev>
In-Reply-To: <24871.rc111489927@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev> <24871.rc111489927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#discussion_r111492917
X-GitHub-Login: elitak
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

I can't really remember, but I think the issue I originally ran into was that some part of that expression had a `null` instead of just being absent, so that's what I came up with. I don't think I had considered putting more than 0 dots on the rhs of the `?`, though. I will just go with your last suggestion, if it works.
