From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Thu, 06 Feb 2020 09:00:43 +0000
Message-ID: <68628.rc375709641@nixpkgs.nixlore.dev>
In-Reply-To: <68628.patch.5e9fcaf48068@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev> <68628.patch.5e9fcaf48068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#discussion_r375709641
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +            version = "1.9.6";
> +            src = pkgs.fetchFromGitHub {
> +                owner = "pyproj4";
> +                repo = "pyproj";
> +                rev = "v${version}rel";
> +                sha256 = "sha256:18v4h7jx4mcc0x2xy8y7dfjq9bzsyxs8hdb6v67cabvlz2njziqy";
> +            };
> +            buildInputs = with python.pkgs; [ cython ];

nativeBuildInputs
