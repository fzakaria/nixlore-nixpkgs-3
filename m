From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Sat, 19 Oct 2019 14:13:31 +0000
Message-ID: <71291.rc336738858@nixpkgs.nixlore.dev>
In-Reply-To: <71291.patch.0c0af28cd597@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.patch.0c0af28cd597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r336738858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/letsencrypt/default.nix b/nixos/tests/common/letsencrypt/default.nix
> @@ -135,47 +135,15 @@ let
> [...]
>      '';
> 
> -    # Until vendored pkcs11 is go 1.9 compatible
> -    preBuild = ''
> -      rm -r go/src/github.com/letsencrypt/boulder/vendor/github.com/miekg/pkcs11
> -    '';
> -
> -    # XXX: Temporarily brought back putting the source code in the output,

Do not remove the explanation. Or maybe change it to the first paragraph of https://github.com/NixOS/nixpkgs/commit/c21b1ede95de8bead6a83b8f182fd17f2c6a0ee0 to be even clearer.
