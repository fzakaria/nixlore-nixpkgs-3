From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: patch unpure /usr/bin/perl
Date: Sun, 26 May 2019 11:56:37 +0000
Message-ID: <62068.rc287594697@nixpkgs.nixlore.dev>
In-Reply-To: <62068.rc287591624@nixpkgs.nixlore.dev>
References: <62068@nixpkgs.nixlore.dev> <62068.rc287591624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62068#discussion_r287594697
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

@aanderse Are you sure you are getting it from the unstable? 18.09 still have the older 3.8.3 version, which works fine.

```
# nix-env -iA unstable.ddclient
installing 'perl5.28.2-ddclient-3.9.0'
these paths will be fetched (0.04 MiB download, 0.21 MiB unpacked):
  /nix/store/x95bjdmipq9b7z29azlvil7ma2xbsk5f-perl5.28.2-ddclient-3.9.0
copying path '/nix/store/x95bjdmipq9b7z29azlvil7ma2xbsk5f-perl5.28.2-ddclient-3.9.0' from 'https://cache.nixos.org'...
building '/nix/store/4k31zy1lh50lvyldmjhs7b926f333g6a-user-environment.drv'...
created 355 symlinks in user environment

# grep -c '/usr/bin/perl' $(which ddclient)
1
# 
```
