From: "RemiDesgrange" <RemiDesgrange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add postgis 2.4.0
Date: Wed, 11 Oct 2017 16:57:45 +0000
Message-ID: <30321.c335876610@nixpkgs.nixlore.dev>
In-Reply-To: <30321@nixpkgs.nixlore.dev>
References: <30321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30321#issuecomment-335876610
X-GitHub-Login: RemiDesgrange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this
``` 
tests.postgis = callSubTests tests/postgis.nix { system = "x86_64-linux"; };
```
in `nixos/release.nix` cause the following trace when `nix-build -A tests.postgis.x86_64-linux nixos/release.nix --show-trace` not sure if I did something wrong 🙀 

````
nix-build -A tests.postgis.x86_64-linux nixos/release.nix --show-trace
error: while evaluating ‘callSubTests’ at /root/nixpkgs/nixos/release.nix:22:22, called from /root/nixpkgs/nixos/release.nix:306:19:
while evaluating ‘discover’ at /root/nixpkgs/nixos/release.nix:23:16, called from /root/nixpkgs/nixos/release.nix:33:28:
while evaluating ‘mapAttrs’ at /root/nixpkgs/lib/attrsets.nix:198:17, called from /root/nixpkgs/nixos/release.nix:25:8:
while evaluating ‘filterAttrs’ at /root/nixpkgs/lib/attrsets.nix:115:23, called from /root/nixpkgs/nixos/release.nix:24:18:
while evaluating ‘concatMap’ at /root/nixpkgs/lib/lists.nix:102:18, called from /root/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /root/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
value is a boolean while a set was expected, at /root/nixpkgs/lib/attrsets.nix:116:62
```
