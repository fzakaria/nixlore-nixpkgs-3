From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 15:55:26 +0000
Message-ID: <21075.rc91858505@nixpkgs.nixlore.dev>
In-Reply-To: <21075.rc91858463@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.rc91858463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r91858505
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [ kubernetes ];
> +
> +  phases = [ "buildPhase" "installPhase" ];
> +
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +  '';
> +

Yeah that makes sense. First punt at doing this so I don't know about all the options yet.
