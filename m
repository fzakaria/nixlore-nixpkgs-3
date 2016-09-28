From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:38:30 +0000
Message-ID: <19023.rc80851069@nixpkgs.nixlore.dev>
In-Reply-To: <19023.r1875043@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.r1875043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80851069
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/calico/policy.nix b/pkgs/applications/networking/cluster/calico/policy.nix
> @@ -0,0 +1,40 @@
> [...]
> +  phases = ["unpackPhase" "installPhase"];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/libexec/calico-policy
> +    cp -R . $out/libexec/calico-policy
> +
> +    substituteInPlace $out/libexec/calico-policy/controller.py \
> +        --replace "/usr/bin/python" "${pythonPackages.python}/bin/python"

${pythonPackages.python.interpreter} will work even when changing to`python3`.
