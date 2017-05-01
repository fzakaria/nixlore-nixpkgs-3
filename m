From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 1.3.2 -> 1.5.0
Date: Mon, 01 May 2017 14:45:40 +0000
Message-ID: <25369.rc114133615@nixpkgs.nixlore.dev>
In-Reply-To: <25369.rc114130138@nixpkgs.nixlore.dev>
References: <25369@nixpkgs.nixlore.dev> <25369.rc114130138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25369#discussion_r114133615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -15,10 +15,10 @@ stdenv.mkDerivation rec {
> [...]
>      repo = "origin";
>      rev = "v${version}";
> -    sha256 = "0zw8zb9c6icigcq6y47ppnjnqyghk2kril07bapbddvgnvbbfp6m";
> +    sha256 = "0qvyxcyca3888nkgvyvqcmybm95ncwxb3zvrzbg2gz8kx6g6350v";
>    };
>  
> -  buildInputs = [ go which ];
> +  buildInputs = [ go which removeReferencesTo makeWrapper ];

this should not be an issue if buildPhase is overriden.
