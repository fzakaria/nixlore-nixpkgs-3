From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: init at 0.13.1
Date: Wed, 07 Dec 2016 01:18:32 +0000
Message-ID: <20937.rc91209580@nixpkgs.nixlore.dev>
In-Reply-To: <20937.rc91044785@nixpkgs.nixlore.dev>
References: <20937@nixpkgs.nixlore.dev> <20937.rc91044785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20937#discussion_r91209580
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

localkube is most probably a problem, as it needs to be static elf x64 binary.
