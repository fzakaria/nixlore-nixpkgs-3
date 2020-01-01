From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Fix perl-substitution in rrsync
Date: Wed, 01 Jan 2020 00:36:28 +0000
Message-ID: <76749.rc362295522@nixpkgs.nixlore.dev>
In-Reply-To: <76749.rc362257854@nixpkgs.nixlore.dev>
References: <76749@nixpkgs.nixlore.dev> <76749.rc362257854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76749#discussion_r362295522
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      substituteInPlace support/rrsync --replace /usr/bin/rsync ${rsync}/bin/rsync
> +    substituteInPlace support/rrsync --replace /usr/bin/perl ${perl}/bin/perl

The proposed change is a no-op:
```
# nix-build -E '(import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/7efeca1721994573434eda026eabd57435092c74.tar.gz") {}).rrsync' -o original
/nix/store/mlqrgi2rly20c1v2vnnf2glax4v334lq-rrsync-3.1.3
# nix-build -E '(import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/c8527a8c2a48ac9b0ee5023179c1c0bf617bef4a.tar.gz") {}).rrsync' -o pr76749 
/nix/store/fwn97zk7li1yv2bynvwlaq23mxfcg713-rrsync-3.1.3
# diff -rs original/ pr76749/           
Files original/bin/rrsync and pr76749/bin/rrsync are identical
```
