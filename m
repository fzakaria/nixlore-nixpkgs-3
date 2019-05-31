From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Fri, 31 May 2019 18:58:07 +0000
Message-ID: <62325.rc289514276@nixpkgs.nixlore.dev>
In-Reply-To: <62325.patch.1de35c7f5ecb@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev> <62325.patch.1de35c7f5ecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#discussion_r289514276
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -265,25 +316,8 @@ let
>            wg set ${name} private-key ${privKey} ${
>              optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}"}
>  
> -          ${concatMapStringsSep "\n" (peer:
> -            assert (peer.presharedKeyFile == null) || (peer.presharedKey == null); # at most one of the two must be set

This assert has been moved down in to the assertions, which provides a reasonable error message than "assertion failed" :P
