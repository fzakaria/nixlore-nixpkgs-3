From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Sat, 01 Oct 2016 13:21:14 +0000
Message-ID: <15785.rc81450080@nixpkgs.nixlore.dev>
In-Reply-To: <15785.patch.ad2b366c05a4@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev> <15785.patch.ad2b366c05a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#discussion_r81450080
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15374,6 +15392,25 @@ in modules // {
> [...]
> +    name = "livereload-${version}";
> +
> +    src = pkgs.fetchurl {
> +      url = "https://github.com/lepture/python-livereload/archive/v${version}.tar.gz";
> +      sha256 = "0m8b4f6wkrsh45ldqrq2l9ynv2dzlgb34bkwc7hzi0cihsfgwaca";
> +    };
> +
> +    buildInputs = with self; [ tornado six ];

are you sure these are not runtime dependencies?
