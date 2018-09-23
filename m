From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: disallow cc in perl
Date: Sun, 23 Sep 2018 13:22:03 +0000
Message-ID: <47207.rc219698731@nixpkgs.nixlore.dev>
In-Reply-To: <47207.rc219698280@nixpkgs.nixlore.dev>
References: <47207@nixpkgs.nixlore.dev> <47207.rc219698280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47207#discussion_r219698731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -118,6 +120,7 @@ let
>            --replace "${
>                if stdenv.cc.cc or null != null then stdenv.cc.cc else "/no-such-path"
>              }" /no-such-path \
> +          --replace "${stdenv.cc}" /no-such-path \

One is wrapped and other is unwrapped.  (that should hold for any platform)
