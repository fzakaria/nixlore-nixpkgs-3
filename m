From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Sun, 30 Apr 2017 12:59:27 +0000
Message-ID: <25296.rc114074837@nixpkgs.nixlore.dev>
In-Reply-To: <25296.patch.401ace9cd32d@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev> <25296.patch.401ace9cd32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#discussion_r114074837
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9140,6 +9140,27 @@ in {
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/t/td-watson/${name}.tar.gz";
> +      sha256 = "1py0g4990jmvq0dn7jasda7f10kzr41bix46hnbyc1rshjzc17hq";
> +    };
> +
> +    propagatedBuildInputs = [ self.requests self.click self.arrow ];
> +
> +    doCheck = false;

if you disable tests, explain why.
