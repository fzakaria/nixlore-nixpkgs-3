From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: patch unpure /usr/bin/perl
Date: Sun, 26 May 2019 15:38:03 +0000
Message-ID: <62068.rc287603235@nixpkgs.nixlore.dev>
In-Reply-To: <62068.rc287591624@nixpkgs.nixlore.dev>
References: <62068@nixpkgs.nixlore.dev> <62068.rc287591624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62068#discussion_r287603235
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -20,7 +20,8 @@ perlPackages.buildPerlPackage rec {
>      substituteInPlace ddclient \
>        --replace 'in the output of ifconfig' 'in the output of ip addr show' \
>        --replace 'ifconfig -a'               '${iproute}/sbin/ip addr show' \
> -      --replace 'ifconfig $arg'             '${iproute}/sbin/ip addr show $arg'
> +      --replace 'ifconfig $arg'             '${iproute}/sbin/ip addr show $arg' \
> +      --replace '/usr/bin/perl'		    '${perl}/bin/perl'

@aanderse this is related to the issue #55786 (the shebang is too long to get picked up in the hydra build https://hydra.nixos.org/build/93701252), until we get that shebang script fixed, we need to replace it manually.
