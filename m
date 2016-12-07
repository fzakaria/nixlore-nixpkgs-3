From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: init at 0.13.1
Date: Wed, 07 Dec 2016 01:31:09 +0000
Message-ID: <20937.rc91210982@nixpkgs.nixlore.dev>
In-Reply-To: <20937.rc91044785@nixpkgs.nixlore.dev>
References: <20937@nixpkgs.nixlore.dev> <20937.rc91044785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20937#discussion_r91210982
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "minikube";
> +  version = "0.13.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://storage.googleapis.com/minikube/releases/v${version}/minikube-${arch}";

In that particular case i find your pull request better, as I can't see an easy way how to do such build on Darwin, as it needs to be static linux binary, and nix can't do mixed architecture builds. While vm support that nix has could solve this, nix does not support other virtualization as KVM, so this is also no go.
