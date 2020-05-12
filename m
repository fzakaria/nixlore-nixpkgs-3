From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: strip more things in cross
Date: Tue, 12 May 2020 03:42:46 +0000
Message-ID: <87435.rc423443915@nixpkgs.nixlore.dev>
In-Reply-To: <87435@nixpkgs.nixlore.dev>
References: <87435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87435#discussion_r423443915
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -159,6 +159,8 @@ let
>          # into $dev/lib/perl5/cross_perl/${version}.
>          wrapProgram $dev/bin/perl --prefix PERL5LIB : \
>            "$dev/lib/perl5/cross_perl/${version}:$out/lib/perl5/${version}:$out/lib/perl5/${version}/$runtimeArch"
> +
> +        $STRIP $dev/bin/perl

Why is not this stripped automatically? Also is not this a wrapper?
