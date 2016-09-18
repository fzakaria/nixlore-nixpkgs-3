From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 1.10.3 -> 1.12.1
Date: Sun, 18 Sep 2016 16:19:50 +0000
Message-ID: <18481.rc79309269@nixpkgs.nixlore.dev>
In-Reply-To: <18481.patch.e927620885d4@nixpkgs.nixlore.dev>
References: <18481@nixpkgs.nixlore.dev> <18481.patch.e927620885d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18481#discussion_r79309269
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bin/* $out/bin
> +  '';
> +
> +  preFixup = ''
> +    # remove references to go compiler
> +    while read file; do
> +      sed -ri "s,${go},$(echo "${go}" | sed "s,$NIX_STORE/[^-]*,$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee,"),g" $file

Is that still necessary when moving the buildInputs to nativeBuildInputs?
