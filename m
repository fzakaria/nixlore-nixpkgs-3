From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 15:14:46 +0000
Message-ID: <25426.rc114571958@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114458003@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114458003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114571958
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -0,0 +1,240 @@
> +{ cfg }: {

JSON has problems that it cannot have comments and extra syntax check of file is a big plus, as some files need to be changed a bit after generation, at least ip and port of the apiserver

I had a derivation of JSON files for each addon when I first started with this addons, but the passing of configuration options to the derivation itself.. its just a little dirty solution to rebuild addons every time configuration changes, at least for me
