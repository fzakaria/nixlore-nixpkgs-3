From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PowerDNS builds broken
Date: Wed, 04 Sep 2019 08:26:48 +0000
Message-ID: <67601.c527798654@nixpkgs.nixlore.dev>
In-Reply-To: <67601@nixpkgs.nixlore.dev>
References: <67601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67601#issuecomment-527798654
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess libressl is based on an older openssl version, which doesn't have whatever breaking change is causing that build to fail agains openssl 1.1

EDIT: I see it doesn't explicitely depend on openssl... strange.

EDIT: pdns_server somehow contains a reference to openssl:

```
/nix/store/11pl3z7qplgrjwxnm4x1k8qzrah3yz5s-powerdns-4.1.9
╚═══bin/pdns_server: ….2-dev/lib/pkgconfig:/nix/store/mml743c5sx09rv57yq76ab5y28fq7xcb-openssl-1.0.2r-dev/lib/pkgconfi…
    => /nix/store/mml743c5sx09rv57yq76ab5y28fq7xcb-openssl-1.0.2r-dev
    ╚═══nix-support/propagated-build-inputs: … /nix/store/zxakqgh34j062xbw52mm67as0prgrfda-openssl-1.0.2r-bin /nix/store/m…
        => /nix/store/zxakqgh34j062xbw52mm67as0prgrfda-openssl-1.0.2r-bin
```
