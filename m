From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: pull kubernetes into PATH and 0.15.0 -> 0.16.0
Date: Wed, 01 Feb 2017 01:15:56 +0000
Message-ID: <22329.rc98811202@nixpkgs.nixlore.dev>
In-Reply-To: <22329.patch.1bfbec330930@nixpkgs.nixlore.dev>
References: <22329@nixpkgs.nixlore.dev> <22329.patch.1bfbec330930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22329#discussion_r98811202
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -17,26 +17,21 @@ stdenv.mkDerivation rec {
>      sha256 = "${checksum}";
>    };
>  
> -  buildInputs = [ ];
> +  buildInputs = [ makeWrapper kubernetes ];

Nit: adding `kubernetes` to the inputs is strictly unnecessary, if all you're doing is write a reference to it into the wrapper script.
