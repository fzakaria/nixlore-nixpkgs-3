From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: Include bash & zsh completion support
Date: Mon, 26 Nov 2018 18:05:33 +0000
Message-ID: <49668.rc236365578@nixpkgs.nixlore.dev>
In-Reply-To: <49668.rc235914890@nixpkgs.nixlore.dev>
References: <49668@nixpkgs.nixlore.dev> <49668.rc235914890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49668#discussion_r236365578
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
> @@ -15,11 +15,18 @@ buildGoPackage rec {
> [...]
> -   meta = with lib; {
> -      description      = "Multi pod and container log tailing for Kubernetes";
> -      homepage         = "https://github.com/wercker/stern";
> -      license          = licenses.asl20;
> -      maintainers      = with maintainers; [ mbode ];
> -      platforms        = platforms.unix;
> -    };
> +  postInstall = ''

Oh nice, that's what I should have done 23 days ago. Coming right up.
