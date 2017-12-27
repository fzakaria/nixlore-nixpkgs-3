From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 2.6.4.2 -> 2.9.3.1
Date: Wed, 27 Dec 2017 15:35:44 +0000
Message-ID: <33104.rc158829560@nixpkgs.nixlore.dev>
In-Reply-To: <33104.rc158805821@nixpkgs.nixlore.dev>
References: <33104@nixpkgs.nixlore.dev> <33104.rc158805821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33104#discussion_r158829560
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
> @@ -23,6 +23,7 @@ python2Packages.buildPythonApplication rec {
>      protobuf
>      dnspython
>      jsonrpclib
> +    pyaes

You can't specify a version, so you should manually check if the required one is available in nixpkgs, and if it isn't, try to upgrade it there. In this case, the one in nixpkgs is [1.6.6](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L15015).

I'm not sure if you can GPG verify checksums, you might want to ask in the IRC channel.
