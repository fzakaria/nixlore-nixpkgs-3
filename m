From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: patch unpure /usr/bin/perl
Date: Sun, 26 May 2019 12:28:27 +0000
Message-ID: <62068.rc287595827@nixpkgs.nixlore.dev>
In-Reply-To: <62068.rc287591624@nixpkgs.nixlore.dev>
References: <62068@nixpkgs.nixlore.dev> <62068.rc287591624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62068#discussion_r287595827
X-GitHub-Login: aanderse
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

Sorry I feel silly now. I went to the linked website which linked github for source code... apparently that has the old version and this is why I got tripped up. Ignore me!
