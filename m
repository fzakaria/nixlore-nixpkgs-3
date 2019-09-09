From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: fixing builds
Date: Mon, 09 Sep 2019 21:32:51 +0000
Message-ID: <68370.rc322464812@nixpkgs.nixlore.dev>
In-Reply-To: <68370.patch.7d4eff97c04a@nixpkgs.nixlore.dev>
References: <68370@nixpkgs.nixlore.dev> <68370.patch.7d4eff97c04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68370#discussion_r322464812
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -34,7 +34,7 @@ let
>            outputHash = dependencies-sha256;
>          };
>  
> -        nativeBuildInputs = [ maven cmake pkgconfig ];
> +        nativeBuildInputs = [ maven cmake pkgconfig jdk ];

Yeah, I don't think it's needed - I was just thinking explicit would be somehow nice.
