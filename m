From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 12:25:07 +0000
Message-ID: <29949.rc142005104@nixpkgs.nixlore.dev>
In-Reply-To: <29949.rc142004387@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.rc142004387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142005104
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -215,6 +215,30 @@ let
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ittner";
> +      repo = "lua-iconv";
> +      rev = "e8d34024a6b185a759733915f116cc5588550261";
> +      sha256 = "0rd76966qlxfp8ypkyrbif76nxnm1acclqwfs45wz3972jsk654i";
> +    };
> +
> +    buildInputs = [];

Look at the definition of `buildLuaPackage`: https://github.com/NixOS/nixpkgs/blob/b5d11a76/pkgs/development/lua-modules/generic/default.nix
Basically it's `mkDerivation` with custom `preBuild` and `buildInputs`. I was not familiar with lua packaging and it appeared that you were attempting to circumvent its utility by overriding both of these attributes. Sorry.
